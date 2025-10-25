import 'dart:async';

import 'package:balacona/core/config/router/app_routes.dart';
import 'package:balacona/core/config/values/assets.gen.dart';
import 'package:balacona/core/core.dart';
import 'package:balacona/core/utils/share_and_url_launch/popular_sites/popular_sites_utils.dart';
import 'package:balacona/material/app_fail_widget.dart';
import 'package:balacona/material/auth_states/guest_bottom_sheet.dart';
import 'package:balacona/material/auth_states/unauthenticated_bottom_sheet.dart';
import 'package:balacona/material/buttons/app_button.dart';
import 'package:balacona/material/media/app_image.dart';
import 'package:balacona/material/media/svg_icon.dart';
import 'package:balacona/material/widgets/show_more_text.dart';
import 'package:balacona/src/common/domain/use_cases/send_rate_use_case.dart';
import 'package:balacona/src/common/presentation/card_container/card_container.dart';
import 'package:balacona/src/common/presentation/rate/rate_dialog.dart';
import 'package:balacona/src/google_maps/presentation/maps_main_cubit.dart';
import 'package:balacona/src/providers/domain/entities/provider_details_entity.dart';
import 'package:balacona/src/providers/presentation/provider_details/provider_details_cubit.dart';
import 'package:balacona/src/providers/presentation/provider_details/provider_details_states.dart';
import 'package:balacona/src/providers/presentation/all_providers/widgets/dotted_divider.dart';
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:skeletonizer/skeletonizer.dart';

enum ProviderDisplayMode {
  normalMode,
  centerMode,
}

class ProviderDetailsPage extends StatefulWidget {
  static const routeName = "/provider_details";
  final int providerId;
  final ProviderDisplayMode mode;
  final bool displayBottomSheet;

  const ProviderDetailsPage({
    super.key,
    required this.providerId,
    this.displayBottomSheet = true,
    this.mode = ProviderDisplayMode.normalMode,
  });

  @override
  State<ProviderDetailsPage> createState() => _ProviderDetailsPageState();
}

class _ProviderDetailsPageState extends State<ProviderDetailsPage> {
  @override
  void initState() {
    super.initState();
    _addUnAuthenticatedListener();
  }

  void _addUnAuthenticatedListener() {
    UnAuthenticatedInterceptor.instance.addListener(
      () {
        UnAuthenticatedBottomSheet.show();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProviderDetailsCubit()
        ..getProviderDetails(widget.providerId, widget.mode),
      child: Scaffold(
        body: BlocBuilder<ProviderDetailsCubit, ProviderDetailsState>(
          builder: (ctx, state) {
            bool isLoading = true;
            ProviderDetailsEntity providerDetailsEntity =
                ProviderDetailsEntity.example;
            if (state.providerDetails.isSuccess) {
              isLoading = false;
              providerDetailsEntity = state.providerDetails.data!;
            } else if (state.providerDetails.isFailure) {
              return AppFailWidget(
                onRetry: () {
                  ctx
                      .read<ProviderDetailsCubit>()
                      .getProviderDetails(widget.providerId, widget.mode);
                },
              );
            }
            return SafeArea(
              child: Skeletonizer(
                enabled: isLoading,
                child: _PageBody(
                  providerEntity: providerDetailsEntity,
                  mode: widget.mode,
                  displayBottomSheet: widget.displayBottomSheet,
                ),
              ),
            );
          },
        ),
        bottomNavigationBar: widget.mode == ProviderDisplayMode.normalMode &&
                widget.displayBottomSheet
            ? SafeArea(
                child: BlocBuilder<ProviderDetailsCubit, ProviderDetailsState>(
                  builder: (context, state) {
                    bool isLoading = true;
                    ProviderDetailsEntity providerDetailsEntity =
                        ProviderDetailsEntity.example;
                    if (state.providerDetails.isSuccess) {
                      isLoading = false;
                      providerDetailsEntity = state.providerDetails.data!;
                    } else if (state.providerDetails.isFailure) {
                      return AppFailWidget(
                        onRetry: () {
                          context
                              .read<ProviderDetailsCubit>()
                              .getProviderDetails(
                                  widget.providerId, widget.mode);
                        },
                      );
                    }
                    return Skeletonizer(
                      enabled: isLoading,
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        child: Row(
                          children: [
                            Expanded(
                              child: AppButton(
                                text: appLocalizer.share,
                                leading: const Padding(
                                  padding: EdgeInsetsDirectional.only(
                                    end: 8,
                                  ),
                                  child: Icon(
                                    Icons.share_outlined,
                                    color: Colors.white,
                                  ),
                                ),
                                trailing: Container(
                                  margin: const EdgeInsetsDirectional.only(
                                    start: 8,
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 2,
                                  ),
                                  constraints: const BoxConstraints(
                                    maxHeight: 24,
                                    minWidth: 24,
                                  ),
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(50),
                                  ),
                                  child: Text(
                                    "${providerDetailsEntity.sharesCount}",
                                    style: TextStyles.medium13.copyWith(
                                      color: AppColors.primary,
                                    ),
                                  ),
                                ),
                                onPressed: () =>
                                    onShare(context, providerDetailsEntity),
                              ),
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            Expanded(
                              child: AppButton(
                                leading: Padding(
                                  padding: const EdgeInsetsDirectional.only(
                                    end: 8,
                                  ),
                                  child: Icon(
                                    Iconsax.star_copy,
                                    color: AppColors.primary,
                                    size: 20,
                                  ),
                                ),
                                buttonColor: AppColors.primary50,
                                text: appLocalizer.rate,
                                textStyle: TextStyles.semiBold16.copyWith(
                                  color: AppColors.primary,
                                ),
                                onPressed: () {
                                  if (AppAuthenticationBloc.of(context)
                                      .isGuest) {
                                    GuestBottomSheet.show(context);
                                    return;
                                  }

                                  RateDialog.show(
                                    context,
                                    id: providerDetailsEntity.id,
                                    type: RateParamsEnum.user,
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
              )
            : null,
      ),
    );
  }

  void onShare(
      BuildContext context, ProviderDetailsEntity providerDetailsEntity) {
    context
        .read<ProviderDetailsCubit>()
        .shareProvider(providerDetailsEntity.id);
    ShareUtils.shareUri(
      "${ApiConstants.domain}/providers/${providerDetailsEntity.id}/share",
    );
  }
}

class _PageBody extends StatelessWidget {
  final ProviderDetailsEntity providerEntity;
  final ProviderDisplayMode mode;
  final bool displayBottomSheet;

  const _PageBody({
    required this.providerEntity,
    required this.mode,
    required this.displayBottomSheet,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          top: 0,
          right: 0,
          left: 0,
          child: SizedBox(
            height: MediaQuery.of(context).size.height * 0.29,
            child: _ImageCarousel(
              providerDetailsEntity: providerEntity,
              mode: mode,
            ),
          ),
        ),
        DraggableScrollableSheet(
          builder: (ctx, controller) => _FullBodyPage(
            providerEntity: providerEntity,
            scrollController: controller,
          ),
          minChildSize:
              mode == ProviderDisplayMode.normalMode && displayBottomSheet
                  ? 0.69
                  : 0.72,
          initialChildSize:
              mode == ProviderDisplayMode.normalMode && displayBottomSheet
                  ? 0.69
                  : 0.72,
        ),
      ],
    );
  }
}

class _FullBodyPage extends StatelessWidget {
  final ProviderDetailsEntity providerEntity;
  final ScrollController scrollController;

  const _FullBodyPage({
    required this.providerEntity,
    required this.scrollController,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: const BorderRadiusDirectional.vertical(
          top: Radius.circular(20),
        ),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(
              vertical: 12,
              horizontal: 20,
            ),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    providerEntity.name,
                    style: TextStyles.bold16.copyWith(
                      color: Colors.white,
                    ),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.star_rate_rounded,
                      color: AppColors.warning500,
                    ),
                    const SizedBox(
                      width: 3,
                    ),
                    Text(
                      "${providerEntity.averageRating}",
                      style: TextStyles.medium14.copyWith(
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(
                      width: 2,
                    ),
                    Text(
                      "(${providerEntity.ratingsCount.toInt()} ${appLocalizer.rate})",
                      style: TextStyles.regular14.copyWith(
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(20).copyWith(bottom: 0),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(12),
                  topRight: Radius.circular(12),
                ),
              ),
              child: SingleChildScrollView(
                controller: scrollController,
                child: Column(
                  children: [
                    CardContainer(
                      padding: EdgeInsets.zero,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(12),
                                child: Text(
                                  appLocalizer.description,
                                  style: TextStyles.medium14,
                                ),
                              ),
                              const Spacer(),
                              if (providerEntity.category?.name != null)
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.primary50,
                                    borderRadius:
                                        const BorderRadiusDirectional.only(
                                      topEnd: Radius.circular(12),
                                      bottomStart: Radius.circular(12),
                                    ),
                                  ),
                                  child: Text(
                                    "${providerEntity.category?.name}",
                                    style: TextStyles.medium14.copyWith(
                                      color: AppColors.primary,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                          Padding(
                            padding: const EdgeInsets.all(12),
                            child: ExpandableText(
                              text: providerEntity.description,
                              textStyle: TextStyles.light14.copyWith(
                                color: AppColors.text2,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: 12,
                    ),
                    GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () {
                        LaunchUrlUtils.openGoogleMapsApp(
                          latitude: providerEntity.lat.toDouble(),
                          longitude: providerEntity.lng.toDouble(),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: AppColors.grey2Color,
                            )),
                        child: Row(
                          children: [
                            Icon(Iconsax.location_copy, color: AppColors.primary),
                            const SizedBox(width: 8),
                            Text(
                              appLocalizer.location,
                              style: TextStyles.medium16.copyWith(
                                decoration: TextDecoration.underline,
                                decorationColor: AppColors.primary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 12,
                    ),
                    if ((providerEntity.socialMediaLinks != null &&
                            providerEntity.socialMediaLinks?.getSocialLinks
                                    .isNotEmpty ==
                                true) ||
                        providerEntity.phoneNumbers.isNotEmpty ||
                        providerEntity.whatsappNumber.isNotEmpty)
                      _CardWidget(
                        title: appLocalizer.contactInformation,
                        children: [
                          if (providerEntity.phoneNumbers.isNotEmpty)
                            _TileWidget(
                              icon: AppIcons.callBorderIc,
                              hasSeperator: true,
                              children: providerEntity.phoneNumbers.map(
                                (e) {
                                  return GestureDetector(
                                    behavior: HitTestBehavior.opaque,
                                    onTap: () =>
                                        LaunchUrlUtils.openPhoneNumber(e),
                                    child: Text(
                                      e,
                                      style: TextStyles.regular14,
                                    ),
                                  );
                                },
                              ).toList(),
                            ),
                          if (providerEntity.whatsappNumber.isNotEmpty)
                            const SizedBox(height: 16),
                          if (providerEntity.whatsappNumber.isNotEmpty)
                            _TileWidget(
                              icon:
                                  const $AssetsPopularSitesIconsGen().whatsapp,
                              hasSeperator: true,
                              children: [
                                GestureDetector(
                                  behavior: HitTestBehavior.opaque,
                                  onTap: () => LaunchUrlUtils.openInWhatsApp(
                                      providerEntity.whatsappNumber),
                                  child: Text(
                                    providerEntity.whatsappNumber,
                                    style: TextStyles.regular14,
                                  ),
                                ),
                              ],
                            ),
                          const SizedBox(height: 16),
                          if (providerEntity.socialMediaLinks != null)
                            _TileWidget(
                              centerchildren: true,
                              children: [
                                Wrap(
                                  spacing: 23,
                                  runSpacing: 23,
                                  children: providerEntity
                                      .socialMediaLinks!.getSocialLinks
                                      .map(
                                    (url) {
                                      return PopularSitesLinksUtils(url)
                                          .builder(
                                        context,
                                        (url, launchFun, siteWidget) {
                                          return InkWell(
                                            borderRadius:
                                                BorderRadius.circular(100),
                                            onTap: launchFun,
                                            child: Container(
                                              height: 32,
                                              width: 32,
                                              padding: const EdgeInsets.all(8),
                                              decoration: BoxDecoration(
                                                color: const Color(0xffF7F8FA),
                                                border: Border.all(
                                                  color: AppColors.borderColor,
                                                ),
                                                shape: BoxShape.circle,
                                              ),
                                              child: FittedBox(
                                                child: siteWidget,
                                              ),
                                            ),
                                          );
                                        },
                                      );
                                    },
                                  ).toList(),
                                )
                              ],
                            ),
                          const SizedBox(height: 4),
                        ],
                      ),
                    const SizedBox(
                      height: 12,
                    ),
                    if (providerEntity.branches.isNotEmpty)
                      _CardWidget(
                        spacing: 12,
                        title: appLocalizer.branches,
                        children: List.generate(
                          providerEntity.branches.length,
                          (index) => _BranchTile(
                            branch: providerEntity.branches[index],
                          ),
                        ),
                      ),
                    const SizedBox(
                      height: 12,
                    ),
                    if (providerEntity.workingTimeSlots
                        .where((e) => e.times.isNotEmpty)
                        .toList()
                        .isNotEmpty)
                      _WorkingTimesTile(
                        workingTimeSlots: providerEntity.workingTimeSlots
                            .where((e) => e.times.isNotEmpty)
                            .toList(),
                      ),
                    const SizedBox(
                      height: 12,
                    ),
                    if (providerEntity.comments.isNotEmpty)
                      CardContainer(
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  appLocalizer.comments,
                                  style: TextStyles.semiBold16,
                                ),
                                TextButton(
                                  onPressed: () => AppRouter.push(
                                    _ShowAllCommentsPage(
                                      allComments: providerEntity.comments,
                                    ),
                                  ),
                                  child: Text(
                                    appLocalizer.showMore,
                                    style: TextStyles.semiBold14.copyWith(
                                      color: AppColors.greyColor,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            if (providerEntity.comments.isNotEmpty)
                              SizedBox(
                                height: 100,
                                child: _CommentsPageView(
                                  allComments:
                                      providerEntity.comments.take(5).toList(),
                                ),
                              ),
                            if (providerEntity.comments.isEmpty)
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 15,
                                ),
                                child: Text(appLocalizer.noData),
                              ),
                          ],
                        ),
                      ),
                    const SizedBox(
                      height: 38,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ImageCarousel extends StatefulWidget {
  final ProviderDetailsEntity providerDetailsEntity;
  final ProviderDisplayMode mode;
  const _ImageCarousel({
    required this.providerDetailsEntity,
    required this.mode,
  });

  @override
  State<_ImageCarousel> createState() => _ImageCarouselState();
}

class _ImageCarouselState extends State<_ImageCarousel> {
  List<String>? items;
  String? featuredTag;

  final PageController _controller = PageController();
  int currentPage = 0;
  Timer? _timer;
  Tween<double> tween = Tween<double>(
    begin: 0.9,
    end: 1,
  );
  @override
  void initState() {
    super.initState();
    items = widget.providerDetailsEntity.gallery.map((e) => e.url).toList();
    featuredTag = widget.providerDetailsEntity.featuredTag;
    _controller.addListener(() {
      final page = _controller.page?.round() ?? 0;
      if (page != currentPage) {
        setState(() {
          currentPage = page;
        });
        resetTimer();
      }
    });
    automaticScrollEveryFiveSec();
  }

  void automaticScrollEveryFiveSec() {
    _timer = Timer.periodic(const Duration(seconds: 5), (timer) {
      if (currentPage < items!.length - 1) {
        currentPage++;
      } else {
        currentPage = 0;
      }
      _controller.animateToPage(
        currentPage,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeIn,
      );
    });
  }

  void resetTimer() {
    _timer?.cancel();
    automaticScrollEveryFiveSec();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, t) {
        if (!didPop &&
            !context
                .read<ProviderDetailsCubit>()
                .state
                .providerDetails
                .isLoading) {
          if (AppRouter.isFirst(context)) {
            AppRouter.pushReplacementNamed(AppRoutes.home);
          } else {
            AppRouter.pop(
              data: widget.providerDetailsEntity.isFavorite,
            );
          }
        }
      },
      child: Stack(
        children: [
          Positioned.fill(
            child: PageView.builder(
              controller: _controller,
              itemCount: items?.length ?? 0,
              itemBuilder: (context, index) => AppImage(
                path: items?[index] ?? "",
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            top: 0,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 16,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      color: Colors.white.withAlpha(51),
                    ),
                    child: IconButton(
                      onPressed: () => Navigator.pop(
                          context, widget.providerDetailsEntity.isFavorite),
                      icon: const Icon(
                        Icons.arrow_back,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  if (widget.mode == ProviderDisplayMode.normalMode)
                    Bounce(
                      onTap: () {
                        if (AppAuthenticationBloc.of(context).isGuest) {
                          GuestBottomSheet.show(context);
                          return;
                        }
                        context
                            .read<ProviderDetailsCubit>()
                            .toggleFavorite(widget.providerDetailsEntity.id);
                      },
                      child: Container(
                        height: 40,
                        padding: const EdgeInsets.symmetric(
                          vertical: 1,
                          horizontal: 8,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            Text(
                              "${widget.providerDetailsEntity.favoritesCount}",
                              style: TextStyles.regular14.copyWith(
                                color: AppColors.primary,
                              ),
                            ),
                            const SizedBox(
                              width: 4,
                            ),
                            Icon(
                              (widget.providerDetailsEntity.isFavorite)
                                  ?  Icons.bookmark : Icons.bookmark_border,
                              size: 16,
                              color: AppColors.primary,
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          if (widget.mode == ProviderDisplayMode.centerMode)
            Positioned(
              left: 20,
              bottom: 34,
              child: TweenAnimationBuilder<double>(
                tween: tween,
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                builder: (context, scale, child) {
                  return AnimatedScale(
                    scale: scale,
                    onEnd: () {
                      setState(() {
                        // Swap begin and end to restart animation
                        tween = Tween<double>(
                          begin: tween.end!,
                          end: tween.begin!,
                        );
                      });
                    },
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                    child: Container(
                      height: 40,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Text(
                            "${widget.providerDetailsEntity.eventsCount ?? 0} ${appLocalizer.event}",
                            style: TextStyles.regular14.copyWith(
                              color: AppColors.secondary400,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          if (featuredTag != null &&
              widget.mode == ProviderDisplayMode.normalMode)
            Positioned(
              left: 20,
              bottom: 34,
              child: TweenAnimationBuilder<double>(
                tween: tween,
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                builder: (context, scale, child) {
                  return AnimatedScale(
                    scale: scale,
                    onEnd: () {
                      setState(() {
                        // Swap begin and end to restart animation
                        tween = Tween<double>(
                          begin: tween.end!,
                          end: tween.begin!,
                        );
                      });
                    },
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                    child: Container(
                      height: 40,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Text(
                            featuredTag!,
                            style: TextStyles.regular14.copyWith(
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          Positioned(
            bottom: 30,
            left: 0,
            right: 0,
            child: Wrap(
              alignment: WrapAlignment.center,
              runAlignment: WrapAlignment.center,
              // mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                items?.length ?? 0,
                (index) => AnimatedContainer(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 2,
                  ),
                  height: 4,
                  width: currentPage == index ? 12 : 4,
                  duration: const Duration(milliseconds: 300),
                  decoration: BoxDecoration(
                    color: currentPage == index
                        ? Colors.white
                        : Colors.white.withAlpha(150),
                    borderRadius: BorderRadius.circular(50),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CardWidget extends StatelessWidget {
  const _CardWidget({
    required this.children,
    required this.title,
    this.spacing = 0,
  });
  final List<Widget> children;
  final String title;
  final double spacing;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: AppColors.grey2Color,
          )),
      child: Column(
        spacing: 12,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyles.medium16,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            spacing: spacing,
            children: children,
          ),
        ],
      ),
    );
  }
}

class _TileWidget extends StatelessWidget {
  const _TileWidget({
    this.icon,
    required this.children,
    this.hasSeperator = false,
    this.centerchildren = false,
  });
  final String? icon;
  final List<Widget> children;
  final bool hasSeperator;
  final bool centerchildren;

  @override
  Widget build(BuildContext context) {
    // Create a new list where each item is followed by a separator
    final List<Widget> items = [];
    for (int i = 0; i < children.length; i++) {
      items.add(children[i]);
      if (i != children.length - 1 && hasSeperator) {
        items.add(const Text(
          '-',
          style: TextStyles.medium14,
        ));
      }
    }
    return Row(
      children: [
        Expanded(
          child: Stack(
            alignment: AlignmentDirectional.centerStart,
            children: [
              Container(
                width: double.infinity,
                padding: EdgeInsetsDirectional.only(
                  start: icon != null ? 21 : 0,
                ),
                margin: const EdgeInsetsDirectional.only(
                  start: 19,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  crossAxisAlignment: centerchildren
                      ? CrossAxisAlignment.center
                      : CrossAxisAlignment.start,
                  children: [
                    Wrap(runSpacing: 2, spacing: 2, children: items),
                  ],
                ),
              ),
              if (icon != null)
                Container(
                  height: 32,
                  width: 32,
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.borderColor),
                    shape: BoxShape.circle,
                    color: const Color(0xffF7F8FA),
                  ),
                  child: Center(
                    child: AppSvgIcon(
                      path: icon!,
                      size: 16,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _BranchTile extends StatefulWidget {
  final Branch branch;

  const _BranchTile({
    required this.branch,
  });

  @override
  State<_BranchTile> createState() => _BranchTileState();
}

class _BranchTileState extends State<_BranchTile> {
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
        widget.branch.name,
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
              const Row(),
              Text(
                appLocalizer.description,
                style: TextStyles.semiBold14,
              ),
              const SizedBox(
                height: 4,
              ),
              Text(
                widget.branch.description,
                style: TextStyles.regular14.copyWith(
                  color: AppColors.text2,
                ),
              ),
              if (widget.branch.city?.name != null)
                const SizedBox(
                  height: 12,
                ),
              if (widget.branch.city?.name != null)
                Text(
                  appLocalizer.city,
                  style: TextStyles.semiBold14,
                ),
              if (widget.branch.city?.name != null)
                const SizedBox(
                  height: 4,
                ),
              if (widget.branch.city?.name != null)
                Text(
                  "${widget.branch.city?.name}",
                  style: TextStyles.regular14.copyWith(
                    color: AppColors.text2,
                  ),
                ),
              const SizedBox(
                height: 12,
              ),
              Text(
                appLocalizer.location,
                style: TextStyles.semiBold14,
              ),
              const SizedBox(
                height: 4,
              ),
              GestureDetector(
                onTap: () => LaunchUrlUtils.openGoogleMapsApp(
                    latitude: widget.branch.lat, longitude: widget.branch.lng),
                child: Text(
                  widget.branch.address,
                  style: TextStyles.semiBold14.copyWith(
                    color: AppColors.text2,
                    decoration: TextDecoration.underline,
                    decorationColor: AppColors.text2,
                  ),
                ),
              ),
              const SizedBox(
                height: 12,
              ),
            ],
          ),
        )
      ],
    );
  }
}

class _WorkingTimesTile extends StatefulWidget {
  final List<WorkingTimeSlot> workingTimeSlots;

  const _WorkingTimesTile({
    required this.workingTimeSlots,
  });

  @override
  State<_WorkingTimesTile> createState() => _WorkingTimesTileState();
}

class _WorkingTimesTileState extends State<_WorkingTimesTile> {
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
        appLocalizer.workingTime,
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
            end: 12,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: List.generate(
              widget.workingTimeSlots.length,
              (index) => Container(
                padding: const EdgeInsets.all(12),
                margin: const EdgeInsets.only(
                  bottom: 16,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: AppColors.grey2Color,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(widget.workingTimeSlots[index].day),
                    const SizedBox(
                      height: 12,
                    ),
                    for (final TimeRange time
                        in widget.workingTimeSlots[index].times)
                      Row(
                        children: [
                          Text(time.from),
                          const Expanded(
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: 24,
                              ),
                              child: DottedDividerWithEnds(),
                            ),
                          ),
                          Text(time.to),
                        ],
                      ),
                  ],
                ),
              ),
            ),
          ),
        )
      ],
    );
  }
}

class _CommentsPageView extends StatefulWidget {
  final List<CommentEntity> allComments;
  const _CommentsPageView({
    required this.allComments,
  });

  @override
  State<_CommentsPageView> createState() => _CommentsPageViewState();
}

class _CommentsPageViewState extends State<_CommentsPageView> {
  int _currentIndex = 0;
  final PageController _pageController = PageController();

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: PageView.builder(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            itemCount: widget.allComments.length,
            itemBuilder: (context, index) => _CommentCard(
              comment: widget.allComments[index],
            ),
          ),
        ),
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: Wrap(
            alignment: WrapAlignment.center,
            runAlignment: WrapAlignment.center,
            children: List.generate(
              widget.allComments.length,
              (i) => AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(
                  horizontal: 4,
                ),
                width: _currentIndex == i ? 16 : 4,
                height: 4,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  color: _currentIndex == i
                      ? AppColors.primary
                      : Colors.transparent,
                  border: Border.all(
                    color: _currentIndex == i
                        ? Colors.transparent
                        : AppColors.greyColor,
                    width: 0.8,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _CommentCard extends StatelessWidget {
  final CommentEntity comment;
  final int? maxLines;
  const _CommentCard({required this.comment, this.maxLines = 2});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Row(
          children: [
            Text(
              comment.user,
              style: TextStyles.medium16,
            ),
            const Spacer(),
            ...List.generate(
              comment.rate,
              (i) => Icon(
                Icons.star_rounded,
                color: AppColors.warning500,
              ),
            ),
            Text(
              "(${comment.rate} / 5)",
              textDirection: TextDirection.ltr,
              style: TextStyles.regular14.copyWith(
                color: AppColors.greyColor,
              ),
              textAlign: TextAlign.right,
            ),
          ],
        ),
        const SizedBox(
          height: 8,
        ),
        Flexible(
          child: Text(
            comment.comment,
            textAlign: TextAlign.start,
            overflow: maxLines != null ? TextOverflow.ellipsis : null,
            maxLines: maxLines,
          ),
        ),
        const SizedBox(
          height: 16,
        ),
      ],
    );
  }
}

class _ShowAllCommentsPage extends StatelessWidget {
  final List<CommentEntity> allComments;
  const _ShowAllCommentsPage({required this.allComments});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          appLocalizer.comments,
          style: TextStyles.semiBold16,
        ),
      ),
      body: CustomScrollView(
        scrollBehavior: const BouncingScrollBehavior(),
        slivers: [
          SliverAnimatedList(
            initialItemCount: allComments.length,
            itemBuilder: (context, index, animation) => SizeTransition(
              sizeFactor: animation,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                margin: const EdgeInsets.symmetric(
                  vertical: 8,
                  horizontal: 20,
                ),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: AppColors.grey2Color,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: _CommentCard(
                  comment: allComments[index],
                  maxLines: null,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
