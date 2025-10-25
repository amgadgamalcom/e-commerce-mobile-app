import 'dart:io';
import 'dart:typed_data';

import 'package:balacona/core/core.dart';
import 'package:balacona/core/di/di.dart';
import 'package:balacona/material/buttons/app_button.dart';
import 'package:balacona/material/media/pdf_preview_page.dart';
import 'package:balacona/material/media/svg_icon.dart';
import 'package:balacona/material/spin_kit_loading_widget.dart';
import 'package:balacona/material/toast/app_toast.dart';
import 'package:balacona/material/widgets/riyal_price_text.dart';
import 'package:balacona/src/common/presentation/card_container/card_container.dart';
import 'package:balacona/src/orders/domain/entities/order_details_entity.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

class ProductTaxReceiptPage extends StatelessWidget {
  final ProductOrderDetailsModel model;
  const ProductTaxReceiptPage({
    super.key,
    required this.model,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          appLocalizer.taxReceipt,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
          ),
          child: Column(
            children: [
              const SizedBox(
                height: 20,
              ),
              Hero(
                tag: model.qrCode,
                child: AppSvgIcon(
                  path: model.qrCode,
                  height: 128,
                  placholder: const SpinKitLoadingWidget(),
                ),
              ),
              const SizedBox(
                height: 8,
              ),
              Hero(
                tag: model.serialNumber,
                child: Text(
                  "${appLocalizer.orderNumber}: #${model.serialNumber}",
                  style: TextStyles.regular16.copyWith(
                    color: AppColors.text2,
                  ),
                ),
              ),
              Text(
                "${appLocalizer.createdAt}: ${DateFormat('dd/MM/yyyy', getLocale.languageCode).format(model.createdAt)}",
                style: TextStyles.regular16.copyWith(
                  color: AppColors.text2,
                ),
              ),
              const SizedBox(
                height: 24,
              ),
              CardContainer(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      appLocalizer.receiptDetails,
                      style: TextStyles.medium14,
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    Column(
                      spacing: 12,
                      children: [
                        const Divider(),
                        _PriceTileSummery(
                          title: appLocalizer.customerName,
                          valueText: model.customer.name,
                        ),
                        _PriceTileSummery(
                          title: appLocalizer.centerName,
                          valueText: model.systemStore.name,
                        ),
                        _PriceTileSummery(
                          title: appLocalizer.orderNumber,
                          valueText: model.serialNumber,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 16,
              ),
              CardContainer(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      appLocalizer.productsDetails,
                      style: TextStyles.medium14,
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    Column(
                      spacing: 12,
                      children: [
                        const Divider(),
                        Row(
                          spacing: 40,
                          children: [
                            Expanded(
                              child: Text(
                                appLocalizer.productName,
                                maxLines: 1,
                                style: TextStyles.regular14.copyWith(
                                    color: AppColors.text2,
                                    overflow: TextOverflow.ellipsis),
                              ),
                            ),
                            Text(
                              appLocalizer.quantity,
                              maxLines: 1,
                              style: TextStyles.regular14.copyWith(
                                  color: AppColors.text2,
                                  overflow: TextOverflow.ellipsis),
                            ),
                            Text(
                              appLocalizer.price,
                              maxLines: 1,
                              style: TextStyles.regular14.copyWith(
                                  color: AppColors.text2,
                                  overflow: TextOverflow.ellipsis),
                            ),
                          ],
                        ),
                        ...List.generate(
                          model.products.length,
                          (index) => Row(
                            spacing: 30,
                            children: [
                              Expanded(
                                child: Text(
                                  model.products[index].name,
                                  maxLines: 1,
                                  style: TextStyles.medium14.copyWith(
                                      overflow: TextOverflow.ellipsis),
                                ),
                              ),
                              Text(
                                model.products[index].quantity.toString(),
                                maxLines: 1,
                                style: TextStyles.regular14
                                    .copyWith(overflow: TextOverflow.ellipsis),
                              ),
                              RiyalPriceText(
                                price: model.products[index].price.toString(),
                                currencyTextStyle: TextStyles.bold16.copyWith(
                                  color: AppColors.secondary400,
                                ),
                                priceTextStyle: TextStyles.bold16.copyWith(
                                  color: Colors.black,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 16,
              ),
              CardContainer(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      appLocalizer.priceDetails,
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    Divider(
                      color: AppColors.borderColor,
                    ),
                    const SizedBox(
                      height: 12,
                    ),
                    Column(
                      spacing: 4,
                      children: [
                        _PriceTileSummery(
                          title: appLocalizer.totalProductsPrice,
                          price: model.totalProductsPrice,
                        ),
                        _PriceTileSummery(
                          title: appLocalizer.tax,
                          price: model.taxPrice,
                        ),
                        _PriceTileSummery(
                          title: appLocalizer.deliveryPrice,
                          price: model.deliveryPrice,
                        ),
                        _PriceTileSummery(
                          title: appLocalizer.totalPriceTaxIncluded,
                          price: model.totalIncludesTax,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          spacing: 12,
          children: [
            Expanded(
              child: AppButton(
                text: appLocalizer.download,
                onPressed: () => savePdfToStorage(
                  context,
                  url: model.invoice,
                  filename: model.serialNumber,
                ),
              ),
            ),
            Expanded(
              child: AppButton(
                text: appLocalizer.openPDF,
                onPressed: () => AppRouter.push(
                  PdfPreviewPage(
                    path: model.invoice,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> savePdfToStorage(
    BuildContext ctx, {
    required String url,
    required String filename,
  }) async {
    try {
      // Request permission for Android
      if (Platform.isAndroid) {
        final status = await Permission.manageExternalStorage.request();
        if (!status.isGranted) {
          if (ctx.mounted) {
            AppToasts.error(ctx, message: appLocalizer.enablePermission);
          }
          return;
        }
      }

      // Get save directory
      Directory saveDir;
      if (Platform.isAndroid) {
        saveDir = Directory('/storage/emulated/0/Download');
      } else {
        saveDir = await getApplicationDocumentsDirectory();
      }

      final filePath = '${saveDir.path}/$filename.pdf';

      final dio = injector<DioHelper>();
      final response = await dio.getFile(
        url: url,
      );
      final file = File(filePath);
      await file.writeAsBytes(response);

      if (ctx.mounted) {
        AppToasts.success(ctx, message: appLocalizer.doneSuccessfully);
      }
    } catch (e) {
      if (ctx.mounted) {
        AppToasts.error(ctx, message: appLocalizer.unexpectedError);
      }
    }
  }
}

class _PriceTileSummery extends StatelessWidget {
  final String title;
  final String? price;
  final String? valueText;
  const _PriceTileSummery({
    required this.title,
    this.price,
    this.valueText,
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
        const SizedBox(
          width: 9,
        ),
        if (price != null)
          Flexible(
            child: RiyalPriceText(
              price: price!,
              priceTextStyle: TextStyles.bold16.copyWith(
                color: AppColors.primary900,
              ),
              currencyTextStyle: TextStyles.bold16.copyWith(
                color: AppColors.secondary400,
              ),
            ),
          ),
        if (valueText != null)
          Flexible(
            child: Text(
              valueText!,
              textAlign: TextAlign.end,
              style: TextStyles.regular14,
            ),
          ),
      ],
    );
  }
}
