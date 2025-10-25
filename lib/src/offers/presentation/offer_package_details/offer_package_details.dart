import 'package:balacona/core/core.dart';
import 'package:balacona/material/app_fail_widget.dart';
import 'package:balacona/material/buttons/app_button.dart';
import 'package:balacona/material/media/svg_icon.dart';
import 'package:balacona/material/spin_kit_loading_widget.dart';
import 'package:balacona/material/toast/app_toast.dart';
import 'package:balacona/material/widgets/riyal_price_text.dart';
import 'package:balacona/src/cart/domain/entity/payment_entity.dart';
import 'package:balacona/src/common/presentation/card_container/card_container.dart';
import 'package:balacona/src/offers/domain/entities/offer_package_details_entity.dart';
import 'package:balacona/src/offers/presentation/offer_package_details/offer_package_details_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../wallet/presentation/payment_web_view/payment_webview_page.dart';

class OfferPackageDetails extends StatelessWidget {
  static const routeName = "/offer_package_details";
  const OfferPackageDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          appLocalizer.subscriptionDetails,
        ),
      ),
      body: BlocBuilder<OfferPackageDetailsCubit, Async<OfferPackageDetailsEntity>>(
        builder: (context, state) {
          if (state.isLoading) {
            return const SpinKitLoadingWidget();
          }
          if (state.isFailure) {
            return AppFailWidget(
              onRetry: () {
                context.read<OfferPackageDetailsCubit>().loadData();
              },
            );
          }
          return Padding(
            padding: const EdgeInsets.all(20),
            child: SingleChildScrollView(
              child: Column(
                spacing: 12,
                children: [
                  CardContainer(
                    child: Column(
                      spacing: 6,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          state.data!.name,
                          style: TextStyles.semiBold16,
                        ),
                        Row(
                          spacing: 10,
                          children: [
                            AppSvgIcon(
                              path: AppIcons.calendarIc,
                              size: 20,
                            ),
                            Text(
                              "${appLocalizer.subsciptionDuration}: ${state.data!.duration} ${appLocalizer.month}",
                              style: TextStyles.regular14.copyWith(
                                color: AppColors.text2,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  CardContainer(
                    child: Column(
                      spacing: 12,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          appLocalizer.features,
                          style: TextStyles.semiBold16,
                        ),
                        _FeatureTile(
                          text: state.data!.features,
                        ),
                      ],
                    ),
                  ),
                  CardContainer(
                    child: Column(
                      spacing: 4,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _PriceTileSummery(
                          title: appLocalizer.price,
                          price: state.data!.price,
                        ),
                        _PriceTileSummery(
                          title: "${appLocalizer.tax} : (${state.data!.packageVat}%)",
                          price: state.data!.packageVatCalculated,
                        ),
                        const Divider(),
                        _PriceTileSummery(
                          title: appLocalizer.totalPriceTaxIncluded,
                          price: state.data!.total.toString(),
                          priceColor: AppColors.secondary400,
                        ),
                      ],
                    ),
                  ),
                  BlocProvider(
                    create: (context) => SubscribeNowCubit(),
                    child: BlocConsumer<SubscribeNowCubit, Async<PaymentEntity>>(
                      listener: (context, state) {
                        if (state.isFailure) {
                          AppToasts.error(context, message: state.errorMessage ?? '');
                        }

                        if (state.isSuccess) {
                          AppRouter.push(PaymentWebViewPage(
                              paymentUrl: state.data!.data.invoice.invoiceURL,
                              onSuccess: () {
                                AppToasts.success(context, message: state.data?.message ?? '');
                                AppRouter.pop(data: true);
                              },
                              onFail: () {
                                AppToasts.error(context, message: appLocalizer.paymentFailed);
                              }));
                        }
                      },
                      builder: (context, state) {
                        if (state.isLoading) {
                          return const SpinKitLoadingWidget();
                        }
                        return AppButton(
                          text: appLocalizer.subscripeNow,
                          onPressed: () => context.read<SubscribeNowCubit>().subscribeNow(),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _FeatureTile extends StatelessWidget {
  final String text;
  const _FeatureTile({
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 10,
      children: [
        Container(
          padding: const EdgeInsets.all(5),
          decoration: BoxDecoration(
            color: AppColors.primary100,
            borderRadius: BorderRadius.circular(50),
          ),
          child: Icon(
            Icons.check_sharp,
            color: AppColors.primary,
            size: 12,
          ),
        ),
        Flexible(
          child: Text(
            text,
            style: TextStyles.regular14.copyWith(
              color: AppColors.text2,
            ),
          ),
        ),
      ],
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
