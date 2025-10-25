import 'dart:ui';

import 'package:balacona/core/core.dart';
import 'package:balacona/material/app_fail_widget.dart';
import 'package:balacona/material/auth_states/guest_bottom_sheet.dart';
import 'package:balacona/material/auth_states/guest_checker_widget.dart';
import 'package:balacona/material/media/app_image.dart';
import 'package:balacona/material/paginated_scroll_view/presentation/paginated_scroll_view_page.dart';
import 'package:balacona/material/sliver/sliver_presistent_header_custom_delegate.dart';
import 'package:balacona/material/spin_kit_loading_widget.dart';
import 'package:balacona/material/toast/app_toast.dart';
import 'package:balacona/src/offers/domain/entities/offer_entity.dart';
import 'package:balacona/src/offers/domain/entities/offers_state_entity.dart';
import 'package:balacona/src/offers/presentation/offer_details/offer_details_page.dart';
import 'package:balacona/src/offers/presentation/offer_package_details/offer_package_details.dart';
import 'package:balacona/src/offers/presentation/all_offers/offers_cubit.dart';
import 'package:balacona/src/offers/presentation/widgets/offer_filter_dialog.dart';
import 'package:balacona/src/providers/presentation/provider_details/provider_details_page.dart';
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:skeletonizer/skeletonizer.dart';
part '../widgets/offer_card.dart';

class OffersPage extends StatefulWidget {
  const OffersPage({super.key});

  @override
  State<OffersPage> createState() => _OffersPageState();
}

class _OffersPageState extends State<OffersPage> {
  final _pageController = ScrollController();
  @override
  void initState() {
    super.initState();
    if (!AppAuthenticationBloc.of(context).isGuest) {
      context.read<OffersStatusCubit>().getStatus();
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          if (!AppAuthenticationBloc.of(context).isGuest)
            Padding(
              padding: const EdgeInsetsDirectional.only(
                end: 15,
              ),
              child: IconButton(
                onPressed: () async {
                  final result = await OfferFilterDialog.show(
                    context,
                    params: context.read<OffersDataCubit>().getParams(),
                  );
                  if (context.mounted && result != null) {
                    context.read<OffersDataCubit>().setParams(result);
                  }
                },
                icon: const Icon(Iconsax.setting_4_copy),
              ),
            ),
        ],
        centerTitle: true,
        title: Text(
          appLocalizer.offers,
          style: TextStyles.semiBold16,
        ),
      ),
      body: GuestCheckerWidget(
        guestWidget: const Center(
          child: Padding(
            padding: EdgeInsets.all(20),
            child: GuestBottomSheet(),
          ),
        ),
        child: BlocBuilder<OffersStatusCubit, Async<OffersStateEntity>>(
          builder: (context, state) {
            if (state.isLoading) {
              return const Center(
                child: SpinKitLoadingWidget(),
              );
            }
            if (state.isFailure) {
              return Center(
                child: AppFailWidget(
                  onRetry: () => context.read<OffersStatusCubit>().getStatus(),
                ),
              );
            }
            return RefreshIndicator(
              onRefresh: () => context.read<OffersDataCubit>().loadInitial(),
              child: CustomScrollView(
                controller: _pageController,
                slivers: [
                  if (state.data!.isSubscribed == false ||
                      state.data!.isExpired == true)
                    SliverPadding(
                      padding: const EdgeInsets.all(20),
                      sliver: SliverPersistentHeader(
                        pinned: true,
                        floating: true,
                        delegate: SliverPersistentHeaderCustomDelegate(
                          height: 20,
                          widget: state.data!.isSubscribed == false &&
                                  state.data!.isExpired == false
                              ? const _NotSubscripedYetWidget()
                              : state.data!.isExpired == true
                                  ? const _ExpiredSubscriptionWidget()
                                  : const SizedBox(),
                        ),
                      ),
                    ),
                  PaginatedSliverListView(
                    controller: _pageController,
                    padding: const EdgeInsets.all(20),
                    cubit: context.read<OffersDataCubit>(),
                    itemLoadingWidget: Skeletonizer(
                      child: OfferCard(
                        model: OffersEntity.example,
                      ),
                    ),
                    itemBuilder: (context, item) => IgnorePointer(
                      ignoring: (state.data?.isExpired ?? true) ||
                          (state.data?.isExpired ?? true),
                      child: OfferCard(
                        model: item,
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _NotSubscripedYetWidget extends StatelessWidget {
  const _NotSubscripedYetWidget();

  @override
  Widget build(BuildContext context) {
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.primary50,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    appLocalizer.offersEncrypted,
                    style: TextStyles.semiBold14,
                  ),
                  Flexible(
                    child: Text(
                      appLocalizer.subscripeNowforOffers,
                      style: TextStyles.semiBold12.copyWith(
                        color: AppColors.text4,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              height: 36,
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(4),
              ),
              child: TextButton(
                child: Text(
                  appLocalizer.subscripeNow,
                  style: TextStyles.semiBold14.copyWith(
                    color: Colors.white,
                  ),
                ),
                onPressed: () async {
                  final result =
                      await AppRouter.pushNamed(OfferPackageDetails.routeName);
                  if (result != null && result == true) {
                    if (context.mounted) {
                      context.read<OffersStatusCubit>().getStatus();
                      context.read<OffersDataCubit>().loadInitial();
                    }
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ExpiredSubscriptionWidget extends StatelessWidget {
  const _ExpiredSubscriptionWidget();

  @override
  Widget build(BuildContext context) {
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.primary50,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    appLocalizer.youAreNotSubscribed,
                    style: TextStyles.semiBold14,
                  ),
                  Flexible(
                    child: Text(
                      appLocalizer.subscribeNowForOffers,
                      style: TextStyles.semiBold12.copyWith(
                        color: AppColors.text4,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(
              width: 9,
            ),
            Container(
              height: 36,
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(4),
              ),
              child: TextButton(
                child: Text(
                  appLocalizer.subscripeNow,
                  style: TextStyles.semiBold14.copyWith(
                    color: Colors.white,
                  ),
                ),
                onPressed: () async {
                  final result =
                      await AppRouter.pushNamed(OfferPackageDetails.routeName);
                  if (result != null && result == true) {
                    if (context.mounted) {
                      context.read<OffersStatusCubit>().getStatus();
                      context.read<OffersDataCubit>().loadInitial();
                    }
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
