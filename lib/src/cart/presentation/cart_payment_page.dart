import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:balacona/core/core.dart';
import 'package:balacona/material/app_loading_widget.dart';
import 'package:balacona/material/auth_states/logged_user_checker_widget.dart';
import 'package:balacona/material/buttons/app_button.dart';
import 'package:balacona/material/overlay/show_dialog.dart';
import 'package:balacona/material/spin_kit_loading_widget.dart';
import 'package:balacona/material/toast/app_toast.dart';
import 'package:balacona/material/widgets/riyal_price_text.dart';
import 'package:balacona/src/cart/domain/entity/payment_entity.dart';
import 'package:balacona/src/cart/presentation/cart_cubit.dart';
import 'package:balacona/src/cart/presentation/cart_cubit_states.dart';
import 'package:balacona/src/cart/presentation/widgets/qr_code_widget.dart';
import 'package:balacona/src/common/presentation/card_container/card_container.dart';
import 'package:balacona/src/orders/domain/entities/order_details_entity.dart';
import 'package:balacona/src/orders/presentation/order_details/products/product_order_details_page.dart';
import 'package:balacona/src/wallet/presentation/payment_web_view/payment_webview_page.dart';
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

class CartPaymentPage extends StatelessWidget {
  static const routeName = "/CartPaymentPage";
  final CartCubit cubit;
  const CartPaymentPage({
    super.key,
    required this.cubit,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          appLocalizer.payment,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: BlocListener<CartCubit, CartCubitState>(
          bloc: cubit,
          listenWhen: (previous, current) =>
              previous.completeOrder != current.completeOrder,
          listener: (ctx, state) async {
            if (state.completeOrder.isLoading) {
              AppLoadingWidget.overlay();
            }
            if (state.completeOrder.isSuccess) {
              AppLoadingWidget.removeOverlay();
              AppRouter.push(PaymentWebViewPage(
                  paymentUrl: state.completeOrder.data!.data.invoice.invoiceURL,
                  onSuccess: () {
                    AppRouter.popUntil();
                    // _SuccessDialog.show(ctx, state.completeOrder.data!);
                    AppRouter.pushNamed(
                      ProductOrderDetailsPage.routeName,
                      arguments: state.completeOrder.data!.data.modelId,
                    );
                  },
                  onFail: () {
                    AppToasts.error(context, message: appLocalizer.paymentFailed);
                  }));
       
            }
            if (state.completeOrder.isFailure) {
              AppLoadingWidget.removeOverlay();
              if (ctx.mounted) {
                AppToasts.error(ctx,
                    message: state.completeOrder.failure!.message);
              }
            }
          },
          child: BlocBuilder<CartCubit, CartCubitState>(
            bloc: cubit,
            builder: (ctx, state) => SingleChildScrollView(
              child: Column(
                children: [
                  CardContainer(
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            LoggedUserCheckerWidget(
                              loggedBuilder: (user) => Text(
                                user.name,
                                style: TextStyles.semiBold16,
                              ),
                            ),
                            Text(
                              cubit.state.selectedLocation.outsideOfAbhaCity
                                  ? appLocalizer.deliveryOutsideOfAbha
                                  : appLocalizer.deliveryInsideOfAbha,
                              style: TextStyles.medium14.copyWith(
                                color: AppColors.secondary400,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 8,
                        ),
                        Row(
                          children: [
                            Icon(
                              Iconsax.location,
                              color: AppColors.primary,
                              size: 16,
                            ),
                            const SizedBox(
                              width: 4,
                            ),
                            Flexible(
                              child: Text(
                                cubit.state.selectedLocation.address ?? "",
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 8,
                        ),
                        Row(
                          children: [
                            Icon(
                              Iconsax.location,
                              color: AppColors.primary,
                              size: 16,
                            ),
                            const SizedBox(
                              width: 4,
                            ),
                            Flexible(
                              child: Bounce(
                                onTap: () => LaunchUrlUtils.openGoogleMapsApp(
                                  latitude: cubit
                                      .state.selectedLocation.latlng!.latitude,
                                  longitude: cubit
                                      .state.selectedLocation.latlng!.longitude,
                                ),
                                child: Text(
                                  appLocalizer.locationOnMap,
                                  style: TextStyles.regular14.copyWith(
                                    color: AppColors.primary,
                                    decoration: TextDecoration.underline,
                                    decorationColor: AppColors.primary,
                                  ),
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
                          price:
                              "${state.getCartData.data?.priceData.subtotalWithoutVat}",
                        ),
                        const SizedBox(
                          height: 4,
                        ),
                        // delivery price
                        _PriceTileSummery(
                          title: appLocalizer.deliveryPrice,
                          price: calculateDeliveryFees(state),
                        ),
                        const SizedBox(
                          height: 4,
                        ),
                        // tax price section
                        _PriceTileSummery(
                          title:
                              "${appLocalizer.tax} (${(state.getCartData.data?.priceData.vatPercent ?? 0)}%)",
                          price: calculateTaxPrice(state),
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
                          price: calculateTotalPrice(state),
                          priceColor: AppColors.secondary400,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: AppButton(
            text: appLocalizer.pay,
            onPressed: () async {
              cubit.completeOrder();
            },
          ),
        ),
      ),
    );
  }

  String calculateDeliveryFees(CartCubitState state) {
    return state.selectedLocation.outsideOfAbhaCity
        ? (state.getCartData.data?.priceData.outsideDeliveryFee ?? 0).toString()
        : (state.getCartData.data?.priceData.insideDeliveryFee ?? 0).toString();
  }

  String calculateTotalPrice(CartCubitState state) {
    return (state.getCartData.data!.priceData.totalWithVat +
            (state.selectedLocation.outsideOfAbhaCity
                ? state.getCartData.data?.priceData.outsideDeliveryFee
                : state.getCartData.data?.priceData.insideDeliveryFee)!)
        .toStringAsFixed(2);
  }

  String calculateTaxPrice(CartCubitState state) {
    return ((state.getCartData.data?.priceData.subtotalWithoutVat ?? 0) *
            (state.getCartData.data?.priceData.vatPercent ?? 0) /
            100)
        .toStringAsFixed(2);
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
          style: TextStyles.regular14.copyWith(
            color: AppColors.text2,
          ),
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

class _SuccessDialog extends StatefulWidget {
  final PaymentEntity completeOrderEntity;
  const _SuccessDialog({
    required this.completeOrderEntity,
  });
  static Future show(
    BuildContext ctx,
    PaymentEntity completeOrderEntity,
  ) async =>
      await showAppDialog(
        context: ctx,
        child: _SuccessDialog(
          completeOrderEntity: completeOrderEntity,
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
          "${appLocalizer.orderNumber} #${widget.completeOrderEntity.data.invoice.invoiceId}",
          style: TextStyles.bold16.copyWith(
            color: AppColors.text4,
          ),
        ),
        const SizedBox(
          height: 8,
        ),
        SizedBox(
          height: 180,
          child: RepaintBoundary(
            key: _qrKey,
            child: QrCodeWidget(
              text: widget.completeOrderEntity.data.invoice.invoiceId.toString(),
            ),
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
                    ProductOrderDetailsPage.routeName,
                    arguments: widget.completeOrderEntity.data.modelId,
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
      final RenderRepaintBoundary boundary =
          _qrKey.currentContext!.findRenderObject() as RenderRepaintBoundary;
      final ui.Image image = await boundary.toImage(pixelRatio: 3.0);
      final ByteData? byteData =
          await image.toByteData(format: ui.ImageByteFormat.png);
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
