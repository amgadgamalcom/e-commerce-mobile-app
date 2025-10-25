import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:balacona/core/core.dart';
import 'package:balacona/material/buttons/app_button.dart';
import 'package:balacona/material/media/app_image.dart';
import 'package:balacona/material/media/svg_icon.dart';
import 'package:balacona/material/overlay/show_dialog.dart';
import 'package:balacona/material/spin_kit_loading_widget.dart';
import 'package:balacona/material/toast/app_toast.dart';
import 'package:balacona/material/widgets/riyal_price_text.dart';
import 'package:balacona/material/widgets/show_more_text.dart';
import 'package:balacona/src/cart/domain/entity/payment_entity.dart';
import 'package:balacona/src/common/presentation/card_container/card_container.dart';
import 'package:balacona/src/events/presentation/event_details/event_details_cubit.dart';
import 'package:balacona/src/events/presentation/event_details/event_details_state.dart';
import 'package:balacona/src/orders/domain/entities/order_details_entity.dart';
import 'package:balacona/src/orders/presentation/order_details/events/event_order_details_page.dart';
import 'package:balacona/src/wallet/presentation/payment_web_view/payment_webview_page.dart';
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gallery_saver_plus/gallery_saver.dart';
import 'package:intl/intl.dart' as intl;
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

class EventCartPage extends StatelessWidget {
  static const String routeName = '/EventCartPage';
  final EventDetailsCubit cubit;
  const EventCartPage({
    super.key,
    required this.cubit,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          appLocalizer.orderSummery,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              CardContainer(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      appLocalizer.centerInfo,
                      style: TextStyles.semiBold16,
                    ),
                    const SizedBox(
                      height: 12,
                    ),
                    Row(
                      children: [
                        AppImage(
                          path: cubit.state.getData.data!.festivalProvider.logo,
                          width: 46,
                          height: 46,
                          radius: 8,
                        ),
                        const SizedBox(
                          width: 12,
                        ),
                        Flexible(
                          child: Text(
                            cubit.state.getData.data!.festivalProvider.name,
                            style: TextStyles.semiBold14,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              CardContainer(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      appLocalizer.eventDetails,
                      style: TextStyles.semiBold16,
                    ),
                    const SizedBox(
                      height: 12,
                    ),
                    Column(
                      spacing: 10,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppImage(
                          path: cubit.state.getData.data!.image ?? "",
                          radius: 8,
                          height: 160,
                          width: double.maxFinite,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                cubit.state.getData.data!.name,
                                style: TextStyles.semiBold16,
                              ),
                            ),
                            Column(
                              children: [
                                RiyalPriceText(
                                  price: cubit.state.getData.data!.price ?? "",
                                  priceTextStyle: TextStyles.semiBold17.copyWith(
                                    color: AppColors.secondary400,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        ExpandableText(
                          text: cubit.state.getData.data!.description,
                          textStyle: TextStyles.light14.copyWith(
                            color: AppColors.text2,
                          ),
                        ),
                        Row(
                          spacing: 10,
                          children: [
                            Expanded(
                              child: _SimpleContainer(
                                title: appLocalizer.date,
                                value: intl.DateFormat('d MMMM y', getLocale.languageCode).format(
                                  cubit.state.getData.data!.festivalDate,
                                ),
                              ),
                            ),
                            Expanded(
                              child: _SimpleContainer(
                                  title: appLocalizer.entryTime,
                                  value:
                                      "${appLocalizer.from} ${cubit.state.getData.data!.startTime.toHHMMa} ${appLocalizer.to} ${cubit.state.getData.data!.endTime.toHHMMa}"),
                            ),
                          ],
                        ),
                        Bounce(
                          onTap: () => LaunchUrlUtils.openGoogleMapsApp(
                            latitude: cubit.state.getData.data!.lat,
                            longitude: cubit.state.getData.data!.lng,
                          ),
                          child: _SimpleContainer(
                            title: appLocalizer.location,
                            value: cubit.state.getData.data!.address,
                            valueTextStyle: TextStyles.semiBold14.copyWith(
                              decoration: TextDecoration.underline,
                              decorationColor: AppColors.text,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              CardContainer(
                child: Column(
                  children: [
                    // total products price section
                    _PriceTileSummery(
                      title: appLocalizer.totalProductsPrice,
                      price: cubit.state.getData.data!.price ?? "",
                    ),
                    const SizedBox(
                      height: 4,
                    ),
                    // tax price section
                    _PriceTileSummery(
                      title: "${appLocalizer.tax} (${cubit.state.getData.data!.festivalTax}%)",
                      price: "${double.parse(cubit.state.getData.data!.festivalTax ?? "0") * double.parse(cubit.state.getData.data!.price ?? "0") / 100}",
                    ),
                    const SizedBox(
                      height: 12,
                    ),
                    Divider(
                      color: AppColors.grey2Color,
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    _PriceTileSummery(
                      title: appLocalizer.totalPriceTaxIncluded,
                      price:
                          "${double.parse(cubit.state.getData.data!.festivalTax ?? "0") * double.parse(cubit.state.getData.data!.price ?? "0") / 100 + double.parse(cubit.state.getData.data!.price ?? "0")}",
                      priceColor: AppColors.secondary400,
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 18,
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: BlocConsumer<EventDetailsCubit, EventDetailsState>(
            listener: (context, state) async {
              if (state.bookEvent.isSuccess) {
                AppRouter.push(PaymentWebViewPage(
                  paymentUrl: state.bookEvent.data!.data.invoice.invoiceURL,
                  onSuccess: () {
                    AppToasts.success(context, message: appLocalizer.payDone);
                    AppRouter.popUntil();
                  },
                  onFail: () {
                    AppToasts.error(context, message: appLocalizer.paymentFailMessage);
                  },
                ));
              }
              if (state.bookEvent.isFailure) {
                if (context.mounted) {
                  AppToasts.error(context, message: state.bookEvent.failure?.message ?? appLocalizer.unexpectedError);
                }
              }
            },
            listenWhen: (previous, current) => previous.bookEvent != current.bookEvent,
            bloc: cubit,
            buildWhen: (previous, current) => previous.bookEvent != current.bookEvent,
            builder: (context, state) {
              if (state.bookEvent.isLoading) {
                return const SizedBox(
                  height: 56,
                  child: SpinKitLoadingWidget(),
                );
              }
              return AppButton(
                text: appLocalizer.pay,
                onPressed: () {
                  cubit.bookEvent(cubit.state.getData.data!.id);
                },
              );
            },
          ),
        ),
      ),
    );
  }
}

class _PriceTileSummery extends StatelessWidget {
  final String title, price;
  final Color? priceColor;
  const _PriceTileSummery({
    required this.title,
    required this.price,
    this.priceColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
        ),
        RiyalPriceText(
          price: price,
          priceTextStyle: TextStyles.bold16.copyWith(
            color: priceColor ?? AppColors.primary,
          ),
        ),
      ],
    );
  }
}

class _SimpleContainer extends StatelessWidget {
  final String title, value;
  final TextStyle? valueTextStyle;
  const _SimpleContainer({
    required this.title,
    required this.value,
    this.valueTextStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(
        minHeight: 68,
      ),
      alignment: AlignmentDirectional.centerStart,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: AppColors.primary50,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 4,
        children: [
          Text(
            title,
            style: TextStyles.semiBold12.copyWith(
              color: AppColors.text2,
            ),
          ),
          Text(
            value,
            style: valueTextStyle ?? TextStyles.semiBold14,
          ),
        ],
      ),
    );
  }
}

class _SuccessDialog extends StatefulWidget {
  final PaymentEntity paymentEntity;
  const _SuccessDialog({
    required this.paymentEntity,
  });
  static Future show(
    BuildContext ctx,
    PaymentEntity paymentEntity,
  ) async =>
      await showAppDialog(
        context: ctx,
        child: _SuccessDialog(
          paymentEntity: paymentEntity,
        ),
      );

  @override
  State<_SuccessDialog> createState() => _SuccessDialogState();
}

class _SuccessDialogState extends State<_SuccessDialog> {
  final GlobalKey _qrKey = GlobalKey();
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 50,
          height: 2,
          decoration: BoxDecoration(
            color: AppColors.text4,
            borderRadius: BorderRadius.circular(50),
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              appLocalizer.qrCode,
              style: TextStyles.bold16,
            ),
            IconButton(
              onPressed: () => AppRouter.pop(),
              icon: const Icon(Icons.close),
            ),
          ],
        ),
        Text(
          "${appLocalizer.orderNumber} #${widget.paymentEntity.data.invoice.invoiceId}",
          style: TextStyles.bold16.copyWith(
            color: AppColors.text4,
          ),
        ),
        const SizedBox(
          height: 8,
        ),
        RepaintBoundary(
          key: _qrKey,
          child: AppSvgIcon(
            path: widget.paymentEntity.status.toString(),
            height: 180,
            placholder: const SpinKitLoadingWidget(),
          ),
        ),
        const SizedBox(
          height: 32,
        ),
        Row(
          children: [
            Expanded(
              child: isLoading
                  ? const SpinKitLoadingWidget()
                  : AppButton(
                      onPressed: () async => await _saveQrToStorage(context),
                      text: appLocalizer.download,
                      textStyle: TextStyles.bold16,
                    ),
            ),
            const SizedBox(
              width: 10,
            ),
            Expanded(
              child: AppButton(
                onPressed: () async {
                  await AppRouter.pushNamed(
                    EventOrderDetailsPage.routeName,
                    arguments: widget.paymentEntity,
                  );
                },
                buttonColor: AppColors.primary50,
                textStyle: TextStyles.bold16.copyWith(
                  color: AppColors.primary,
                ),
                text: appLocalizer.orderDetails,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Future<void> _saveQrToStorage(
    BuildContext ctx,
  ) async {
    setState(() {
      isLoading = true;
    });
    if (Platform.isAndroid) {
      final status = await Permission.manageExternalStorage.request();
      if (!status.isGranted) {
        if (ctx.mounted) {
          AppToasts.error(ctx, message: appLocalizer.enablePermission);
          setState(() {
            isLoading = false;
          });
        }
        return;
      }
    }

    try {
      final RenderRepaintBoundary boundary = _qrKey.currentContext!.findRenderObject() as RenderRepaintBoundary;
      final ui.Image image = await boundary.toImage(pixelRatio: 3.0);
      final ByteData? byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      final Uint8List pngBytes = byteData!.buffer.asUint8List();

      Directory saveDir;
      if (Platform.isAndroid) {
        saveDir = Directory('/storage/emulated/0/Download');
      } else {
        saveDir = await getApplicationDocumentsDirectory();
      }

      final fileName = 'qr_${DateTime.now().millisecondsSinceEpoch}.png';
      final filePath = '${saveDir.path}/$fileName';
      final file = File(filePath);
      await file.writeAsBytes(pngBytes);
      await GallerySaver.saveImage(
        file.path,
        albumName: appLocalizer.appName,
      );

      if (ctx.mounted) {
        AppToasts.success(ctx, message: appLocalizer.doneSuccessfully);
      }
      setState(() {
        isLoading = false;
      });
    } catch (e) {
      if (ctx.mounted) {
        AppToasts.error(ctx, message: appLocalizer.unexpectedError);
      }
      setState(() {
        isLoading = false;
      });
    }
  }
}
