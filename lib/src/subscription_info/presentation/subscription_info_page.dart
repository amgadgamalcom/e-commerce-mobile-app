import 'package:balacona/core/core.dart';
import 'package:balacona/material/buttons/app_button.dart';
import 'package:balacona/material/media/svg_icon.dart';
import 'package:balacona/material/spin_kit_loading_widget.dart';
import 'package:balacona/src/home/presentation/home_cubit.dart';
import 'package:balacona/src/offers/presentation/all_offers/offers_cubit.dart';
import 'package:balacona/src/offers/presentation/offer_package_details/offer_package_details.dart';
import 'package:balacona/src/subscription_info/domain/entity/subscription_info_entity.dart';
import 'package:balacona/src/subscription_info/presentation/subscription_info_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class SubscriptionInfoPage extends StatelessWidget {
  static const routeName = "/SubscriptionInfoPage";
  const SubscriptionInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(appLocalizer.mySubscription),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: BlocProvider(
          create: (context) => SubscriptionInfoCubit()..loadData(),
          child:
              BlocBuilder<SubscriptionInfoCubit, Async<SubscriptionInfoEntity>>(
            builder: (context, state) {
              if (state.isLoading) {
                return const SpinKitLoadingWidget();
              }
              if (state.isFailure) {
                return const _NoSubCard();
              }
              return _SubscriptionCard(
                state.data!,
              );
            },
          ),
        ),
      ),
    );
  }
}

class _SubscriptionCard extends StatelessWidget {
  final SubscriptionInfoEntity entity;
  const _SubscriptionCard(
    this.entity,
  );

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        image: DecorationImage(
          image: AssetImage(AppImages.appbarBackground),
          fit: BoxFit.cover,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    entity.subscription.userName,
                    style: TextStyles.bold20.copyWith(
                      color: AppColors.textInverted,
                    ),
                  ),
                  const SizedBox(
                    height: 4,
                  ),
                  Text(
                    "ID: ${entity.subscription.serialId}",
                    style: TextStyles.regular14.copyWith(
                      color: AppColors.textInverted,
                    ),
                  ),
                ],
              ),
              AppSvgIcon(
                path: AppIcons.appLogo,
                width: 90,
              ),
            ],
          ),
          const SizedBox(
            height: 16,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                appLocalizer.subscriptionStart,
                style: TextStyles.medium14.copyWith(
                  color: AppColors.secondary400,
                ),
              ),
              Text(
                appLocalizer.subscriptionEnd,
                style: TextStyles.medium14.copyWith(
                  color: AppColors.secondary400,
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 4,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                DateFormat('d MMMM y', getLocale.languageCode)
                    .format(entity.subscription.startDate),
                style: TextStyles.regular14.copyWith(
                  color: AppColors.textInverted,
                ),
              ),
              Text(
                DateFormat('d MMMM y', getLocale.languageCode)
                    .format(entity.subscription.endDate),
                style: TextStyles.regular14.copyWith(
                  color: AppColors.textInverted,
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 14,
          ),
          AppButton(
            buttonColor: AppColors.textInverted,
            textStyle: TextStyles.semiBold16.copyWith(
              color: AppColors.primary,
            ),
            text: appLocalizer.showOffers,
            onPressed: () {
              context.read<HomeCubit>().changeCurrentPageIndex(2);
              AppRouter.popUntil();
            },
          ),
        ],
      ),
    );
  }
}

class _NoSubCard extends StatelessWidget {
  const _NoSubCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.primary50,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            appLocalizer.youAreNotSubscribed,
            style: TextStyles.bold14,
          ),
          const SizedBox(
            height: 2,
          ),
          Text(
            appLocalizer.subscribeNowForOffers,
            style: TextStyles.semiBold12.copyWith(
              color: AppColors.text2,
            ),
          ),
          const SizedBox(
            height: 24,
          ),
          AppButton(
            onPressed: () async {
              final result =
                  await AppRouter.pushNamed(OfferPackageDetails.routeName);
              if (result != null && context.mounted && result == true) {
                context.read<SubscriptionInfoCubit>().loadData();
                context.read<OffersStatusCubit>().getStatus();
              }
            },
            text: appLocalizer.subscripeNow,
          ),
        ],
      ),
    );
  }
}
