import 'package:balacona/core/core.dart';
import 'package:balacona/material/buttons/app_button.dart';
import 'package:balacona/material/media/app_image.dart';
import 'package:balacona/material/media/svg_icon.dart';
import 'package:balacona/material/spin_kit_loading_widget.dart';
import 'package:balacona/material/widgets/riyal_price_text.dart';
import 'package:balacona/material/widgets/show_more_text.dart';
import 'package:balacona/src/common/domain/use_cases/send_rate_use_case.dart';
import 'package:balacona/src/common/presentation/card_container/card_container.dart';
import 'package:balacona/src/common/presentation/rate/rate_dialog.dart';
import 'package:balacona/src/more/more_page.dart';
import 'package:balacona/src/orders/domain/entities/get_all_orders_events_params.dart';
import 'package:balacona/src/orders/domain/entities/order_details_entity.dart';
import 'package:balacona/src/orders/presentation/all_orders/all_orders_page.dart';
import 'package:balacona/src/orders/presentation/order_details/events/event_tax_receipt_page.dart';
import 'package:balacona/src/providers/presentation/provider_details/provider_details_page.dart';
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:intl/intl.dart' as intl;

class EventOrderDetailsPage extends StatelessWidget {
  static const routeName = "/EventOrderDetailsPage";
  final EventOrderDetailsModel order;
  const EventOrderDetailsPage({
    super.key,
    required this.order,
  });

  @override
  Widget build(BuildContext context) {
    return _PageSwitcher(
      entity: order,
    );
  }
}

class _PageSwitcher extends StatelessWidget {
  final EventOrderDetailsModel entity;
  const _PageSwitcher({required this.entity});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        title: Text(appLocalizer.orderDetails),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: _OrderDetailsEvent(
          entity: entity,
        ),
      ),
      bottomNavigationBar: _BottomNav(
        entity: entity,
      ),
    );
  }
}

class _BottomNav extends StatelessWidget {
  final EventOrderDetailsModel entity;
  const _BottomNav({
    required this.entity,
  });

  @override
  Widget build(BuildContext context) {
    switch (entity.status) {
      case AllOrdersStatusTypes.done:
        return _RateAndTax(
          entity: entity,
        );
      case AllOrdersStatusTypes.used:
        return _RateAndTax(
          entity: entity,
        );
      // case AllOrdersStatusTypes.newType:
      //   return _RateAndTax(
      //     entity: entity,
      //   );
      default:
        return const SizedBox();
    }
  }
}

class _RateAndTax extends StatelessWidget {
  final EventOrderDetailsModel entity;
  const _RateAndTax({
    required this.entity,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        spacing: 10,
        children: [
          Expanded(
            child: AppButton(
              onPressed: () => AppRouter.push(
                EventTaxReceiptPage(
                  model: entity,
                ),
              ),
              text: appLocalizer.taxReceipt,
            ),
          ),
          if (entity.isRated == false)
            Expanded(
              child: AppButton(
                leading: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Icon(
                    Iconsax.star_copy,
                    color: AppColors.primary,
                    size: 20,
                  ),
                ),
                buttonColor: AppColors.primary50,
                textStyle: TextStyles.semiBold16.copyWith(
                  color: AppColors.primary,
                ),
                onPressed: () async {
                  final results = await RateDialog.show(
                    context,
                    id: entity.event.id,
                    type: RateParamsEnum.orderEvent,
                  );
                  if (results != null && results == true) {
                    AppRouter.pop(
                      data: results,
                    );
                  }
                },
                text: appLocalizer.rate,
              ),
            ),
        ],
      ),
    );
  }
}

class _OrderDetailsEvent extends StatelessWidget {
  final EventOrderDetailsModel entity;
  const _OrderDetailsEvent({
    required this.entity,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 12,
      children: [
        CardContainer(
          child: Column(
            spacing: 12,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      spacing: 4,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        RichText(
                          text: TextSpan(
                            style: TextStyles.semiBold16,
                            children: [
                              TextSpan(
                                text: "${appLocalizer.orderNumber} ",
                                style: TextStyles.semiBold16.copyWith(
                                  color: AppColors.text,
                                ),
                              ),
                              TextSpan(
                                text: "#${entity.serialNumber}",
                                style: TextStyles.semiBold16.copyWith(
                                  color: AppColors.text2,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Text(
                          formatDateTime(entity.createdAt),
                          style: TextStyles.regular14.copyWith(
                            color: AppColors.text2,
                          ),
                        ),
                      ],
                    ),
                  ),
                  _StatusFeatureBadge(
                    orderStatus: entity.status,
                  ),
                ],
              ),
              Divider(
                color: AppColors.borderColor,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(appLocalizer.orderNumber),
                  Bounce(
                    onTap: () => copyToClipboard(
                      context,
                      entity.serialNumber,
                    ),
                    child: Row(
                      spacing: 4,
                      children: [
                        Hero(
                          tag: entity.serialNumber,
                          child: Text(
                            "#${entity.serialNumber}",
                            textDirection: context.oppositeDirectionality,
                            style: TextStyles.regular14.copyWith(
                              color: AppColors.text2,
                            ),
                          ),
                        ),
                        AppSvgIcon(
                          path: AppIcons.copyIc,
                          size: 16,
                          color: AppColors.primary,
                        ),
                      ],
                    ),
                  )
                ],
              ),
              SizedBox(
                height: 70,
                width: 70,
                child: Hero(
                  tag: entity.qrCodeUrl,
                  child: AppSvgIcon(
                    path: entity.qrCodeUrl,
                    placholder: const SpinKitLoadingWidget(),
                  ),
                ),
              ),
            ],
          ),
        ),
        CardContainer(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                appLocalizer.centerInfo,
                style: TextStyles.medium14,
              ),
              const SizedBox(
                height: 8,
              ),
              Divider(
                thickness: 1,
                color: AppColors.borderColor,
              ),
              const SizedBox(
                height: 12,
              ),
              Bounce(
                onTap: () => AppRouter.push(
                  ProviderDetailsPage(
                    providerId: entity.event.id,
                    mode: ProviderDisplayMode.centerMode,
                  ),
                ),
                child: Row(
                  spacing: 8,
                  children: [
                    AppImage.circle(
                      path: entity.event.festivalProvider.logo,
                      dimension: 40,
                    ),
                    Flexible(
                      child: Text(
                        entity.event.festivalProvider.name,
                        style: TextStyles.semiBold14.copyWith(
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                    Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(50),
                      ),
                      child: Transform.rotate(
                        angle: Directionality.of(context) == TextDirection.ltr
                            ? -0.8
                            : 0.8,
                        child: const Icon(
                          Icons.arrow_forward,
                          color: Colors.white,
                          size: 16,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        CardContainer(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                appLocalizer.eventDetails,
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
                spacing: 10,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppImage(
                    path: entity.event.image ?? "",
                    radius: 8,
                    height: 160,
                    width: double.maxFinite,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          entity.event.name,
                          style: TextStyles.semiBold16,
                        ),
                      ),
                      Column(
                        children: [
                          RiyalPriceText(
                            price: entity.price,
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
                    text: entity.event.description,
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
                          value: intl.DateFormat(
                                  'd MMMM y', getLocale.languageCode)
                              .format(
                            entity.event.festivalDate,
                          ),
                        ),
                      ),
                      Expanded(
                        child: _SimpleContainer(
                            title: appLocalizer.entryTime,
                            value:
                                "${appLocalizer.from} ${entity.event.startTime.toHHMMa} ${appLocalizer.to} ${entity.event.endTime.toHHMMa}"),
                      ),
                    ],
                  ),
                  Bounce(
                    onTap: () => LaunchUrlUtils.openGoogleMapsApp(
                      latitude: entity.event.lat,
                      longitude: entity.event.lng,
                    ),
                    child: _SimpleContainer(
                      title: appLocalizer.location,
                      value: entity.event.address,
                      valueTextStyle: TextStyles.semiBold14.copyWith(
                        decoration: TextDecoration.underline,
                        decorationColor: AppColors.text,
                      ),
                    ),
                  ),
                  _TermsOfUseTile(
                    terms: entity.event.usagePolicy,
                  ),
                ],
              ),
            ],
          ),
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
                    title: appLocalizer.eventPrice,
                    price: entity.price,
                  ),
                  _PriceTileSummery(
                    title: appLocalizer.tax,
                    price: entity.taxPrice,
                  ),
                  _PriceTileSummery(
                    title: appLocalizer.totalPriceTaxIncluded,
                    price: entity.totalIncludesTax,
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _StatusFeatureBadge extends StatelessWidget {
  final AllOrdersStatusTypes orderStatus;
  const _StatusFeatureBadge({
    required this.orderStatus,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: 7,
        horizontal: 11.5,
      ),
      decoration: BoxDecoration(
        color: orderStatus.textColor.withAlpha(26),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        orderStatus.title,
        style: TextStyles.regular13.copyWith(
          color: orderStatus.textColor,
        ),
      ),
    );
  }
}

class _PriceTileSummery extends StatelessWidget {
  final String title;
  final String? price;
  final String? valueText;
  final TextStyle? valueTextStyle;
  const _PriceTileSummery({
    required this.title,
    this.price,
    this.valueText,
    this.valueTextStyle,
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
                color: AppColors.secondary400,
              ),
              currencyTextStyle: TextStyles.bold16.copyWith(
                color: AppColors.primary,
              ),
            ),
          ),
        if (valueText != null)
          Flexible(
            child: Text(
              valueText!,
              textAlign: TextAlign.end,
              style: valueTextStyle ?? TextStyles.regular14,
            ),
          ),
      ],
    );
  }
}

String formatDateTime(DateTime dateTime) {
  final formatter = intl.DateFormat('d MMMM y', getLocale.languageCode);
  final formatted = formatter.format(dateTime);
  return formatted;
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

class _TermsOfUseTile extends StatefulWidget {
  final String terms;

  const _TermsOfUseTile({
    required this.terms,
  });

  @override
  State<_TermsOfUseTile> createState() => _TermsOfUseTileState();
}

class _TermsOfUseTileState extends State<_TermsOfUseTile> {
  bool isUp = false;

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      collapsedShape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: AppColors.grey2Color,
        ),
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: AppColors.grey2Color,
        ),
      ),
      title: Text(
        appLocalizer.termsOfUse,
        overflow: isUp ? null : TextOverflow.ellipsis,
        maxLines: isUp ? null : 1,
      ),
      trailing: Transform.flip(
        flipY: isUp,
        child: Icon(
          Icons.arrow_drop_down,
          color: AppColors.primary,
        ),
      ),
      onExpansionChanged: (e) {
        setState(() {
          isUp = e;
        });
      },
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.only(
            start: 12,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Html(
                data: widget.terms,
              ),
            ],
          ),
        )
      ],
    );
  }
}
