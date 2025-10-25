import 'package:balacona/core/core.dart';
import 'package:balacona/core/di/di.dart';
import 'package:balacona/material/app_fail_widget.dart';
import 'package:balacona/material/buttons/app_button.dart';
import 'package:balacona/material/media/app_image.dart';
import 'package:balacona/material/media/svg_icon.dart';
import 'package:balacona/material/widgets/riyal_price_text.dart';
import 'package:balacona/src/common/presentation/card_container/card_container.dart';
import 'package:balacona/src/orders/domain/entities/get_all_orders_events_params.dart';
import 'package:balacona/src/orders/domain/entities/order_details_entity.dart';
import 'package:balacona/src/orders/presentation/order_details/products/product_tax_receipt_page.dart';
import 'package:balacona/src/orders/presentation/order_details/products/rate_order/rate_products_page.dart';
import 'package:balacona/src/orders/presentation/widgets/report/report_dialog.dart';
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:injectable/injectable.dart';
import 'package:intl/intl.dart' as intl;

import '../../../../../material/spin_kit_loading_widget.dart';
import '../events/product_order_by_id_cubit.dart';

class ProductOrderDetailsPage extends StatelessWidget {
  static const routeName = "/ProductOrderDetailsPage";
  final int order;
  const ProductOrderDetailsPage({
    super.key,
    required this.order,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider<OrderByIdCubit>(
      create: (context) => injector<OrderByIdCubit>()..fetchOrderById(order),
      child: BlocBuilder<OrderByIdCubit, Async<ProductOrderDetailsModel>>(
        builder: (context, state) {
          Widget child = const SizedBox();

          if (state.isLoading) {
            child = const SpinKitLoadingWidget();
          }
          if (state.isSuccess) {
            child = SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: _OrderDetailsProduct(
                entity: state.data!,
              ),
            );
          }
          if (state.isFailure) {
            child = Center(
              child: AppFailWidget(
                onRetry: () => context.read<OrderByIdCubit>().fetchOrderById(order),
              ),
            );
          }
          return Scaffold(
            resizeToAvoidBottomInset: false,
            appBar: AppBar(
              title: Text(appLocalizer.orderDetails),
            ),
            body: child,
            bottomNavigationBar: state.isSuccess ? _BottomNav(entity: state.data!) : null,
          );
        },
      ),
    );
  }
}

class _BottomNav extends StatelessWidget {
  final ProductOrderDetailsModel entity;
  const _BottomNav({
    required this.entity,
  });

  @override
  Widget build(BuildContext context) {
    switch (entity.status) {
      case AllOrdersStatusTypes.preparing:
        return _ReportingButton(
          entity: entity,
        );
      case AllOrdersStatusTypes.delivering:
        return _ReportingButton(
          entity: entity,
        );
      case AllOrdersStatusTypes.done:
        return _RateAndTax(
          entity: entity,
        );
      case AllOrdersStatusTypes.used:
        return _RateAndTax(
          entity: entity,
        );
      default:
        return const SizedBox();
    }
  }
}

class _RateAndTax extends StatefulWidget {
  final ProductOrderDetailsModel entity;
  const _RateAndTax({
    required this.entity,
  });

  @override
  State<_RateAndTax> createState() => _RateAndTaxState();
}

class _RateAndTaxState extends State<_RateAndTax> {
  late ProductOrderDetailsModel entity;
  @override
  void initState() {
    super.initState();
    entity = widget.entity;
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, t) {
        if (!didPop) {
          AppRouter.pop(data: entity);
        }
      },
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          spacing: 10,
          children: [
            Expanded(
              child: AppButton(
                onPressed: () {
                  AppRouter.push(
                    ProductTaxReceiptPage(
                      model: entity,
                    ),
                  );
                },
                text: appLocalizer.taxReceipt,
              ),
            ),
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
                  final results = await AppRouter.push(
                    RateProductsPage(
                      model: entity,
                    ),
                  );
                  if (results != null && context.mounted && results.runtimeType == ProductOrderDetailsModel) {
                    setState(() {
                      entity = results as ProductOrderDetailsModel;
                    });
                  }
                },
                text: appLocalizer.rate,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ReportingButton extends StatelessWidget {
  final OrderDetailsEntity entity;
  const _ReportingButton({
    required this.entity,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: AppButton(
        leading: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 8,
          ),
          child: AppSvgIcon(
            path: AppIcons.flagIc,
            size: 20,
          ),
        ),
        text: appLocalizer.report,
        onPressed: () => ReportDialog.show(
          context,
          id: entity.id,
        ),
      ),
    );
  }
}

class _OrderDetailsProduct extends StatelessWidget {
  final ProductOrderDetailsModel entity;
  const _OrderDetailsProduct({
    required this.entity,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 12,
      children: [
        CardContainer(
          child: Row(
            children: [
              Expanded(
                child: Column(
                  spacing: 4,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Hero(
                      tag: entity.serialNumber,
                      child: RichText(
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
        ),
        CardContainer(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                appLocalizer.products,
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
              Column(
                spacing: 12,
                children: List.generate(
                  entity.products.length,
                  (index) => _ProductCardTile(model: entity.products[index]),
                ),
              )
            ],
          ),
        ),
        CardContainer(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                appLocalizer.addressDetails,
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
                spacing: 6,
                children: [
                  _PriceTileSummery(
                    title: appLocalizer.deliveryType,
                    valueText: entity.deliveryDetails.insideOfAbha ? appLocalizer.insideOfAbhaCity : appLocalizer.outsideOfAbhaCity,
                    valueTextStyle: TextStyles.regular14.copyWith(color: AppColors.secondary400),
                  ),
                  _PriceTileSummery(
                    title: appLocalizer.addressDetails,
                    valueText: entity.deliveryDetails.addressDetails,
                  ),
                  _PriceTileSummery(
                    title: appLocalizer.geoLocation,
                    valueText: entity.deliveryDetails.geoAddress,
                    onValueTap: () => LaunchUrlUtils.openGoogleMapsApp(
                      latitude: entity.deliveryDetails.geoLatLng.latitude,
                      longitude: entity.deliveryDetails.geoLatLng.longitude,
                    ),
                    valueTextStyle: TextStyles.regular14.copyWith(
                      decoration: TextDecoration.underline,
                      decorationColor: AppColors.text,
                    ),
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
                    title: appLocalizer.paymentMethod,
                    valueText: entity.paymentWay,
                  ),
                  _PriceTileSummery(
                    title: appLocalizer.totalProductsPrice,
                    price: entity.totalProductsPrice,
                  ),
                  _PriceTileSummery(
                    title: appLocalizer.deliveryPrice,
                    price: entity.deliveryPrice,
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

class _ProductCardTile extends StatelessWidget {
  final CartItemForOrder model;

  const _ProductCardTile({
    required this.model,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        AppImage(
          path: model.mainImage,
          width: 62,
          height: 55,
          radius: 4,
        ),
        const SizedBox(
          width: 8,
        ),
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                spacing: 4,
                children: [
                  Flexible(
                    child: Text(
                      model.name,
                      style: TextStyles.semiBold14,
                    ),
                  ),
                  RiyalPriceText(
                    price: model.totalPrice,
                    currencyTextStyle: TextStyles.bold14.copyWith(
                      color: AppColors.primary,
                    ),
                    priceTextStyle: TextStyles.bold14.copyWith(
                      color: AppColors.secondary400,
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 4,
              ),
              Text(
                "${appLocalizer.quantity}: ${model.quantity}",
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
  final void Function()? onValueTap;
  final TextStyle? valueTextStyle;
  const _PriceTileSummery({
    required this.title,
    this.price,
    this.valueText,
    this.onValueTap,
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
            child: Bounce(
              onTap: onValueTap,
              child: Text(
                valueText!,
                textAlign: TextAlign.end,
                style: valueTextStyle ?? TextStyles.regular14,
              ),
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
