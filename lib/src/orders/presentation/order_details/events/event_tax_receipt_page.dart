import 'package:balacona/core/core.dart';
import 'package:balacona/material/buttons/app_button.dart';
import 'package:balacona/material/media/pdf_preview_page.dart';
import 'package:balacona/material/media/svg_icon.dart';
import 'package:balacona/material/spin_kit_loading_widget.dart';
import 'package:balacona/material/widgets/riyal_price_text.dart';
import 'package:balacona/src/common/presentation/card_container/card_container.dart';
import 'package:balacona/src/orders/domain/entities/order_details_entity.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class EventTaxReceiptPage extends StatelessWidget {
  final EventOrderDetailsModel model;
  const EventTaxReceiptPage({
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
                tag: model.qrCodeUrl,
                child: AppSvgIcon(
                  path: model.qrCodeUrl,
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
                          valueText: model.event.festivalProvider.name,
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
                      appLocalizer.eventDetails,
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
                          title: appLocalizer.eventName,
                          valueText: model.event.name,
                        ),
                        _PriceTileSummery(
                          title: appLocalizer.eventPrice,
                          price: model.price,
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
                          price: model.price,
                        ),
                        _PriceTileSummery(
                          title: appLocalizer.tax,
                          price: model.taxPrice,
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
        child: AppButton(
          text: appLocalizer.openPDF,
          onPressed: () => AppRouter.push(
            PdfPreviewPage(
              path: model.festivalInvoice,
            ),
          ),
        ),
      ),
    );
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
