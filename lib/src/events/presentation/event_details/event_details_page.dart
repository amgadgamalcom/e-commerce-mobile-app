import 'dart:async';

import 'package:balacona/core/config/router/app_routes.dart';
import 'package:balacona/core/core.dart';
import 'package:balacona/material/app_fail_widget.dart';
import 'package:balacona/material/auth_states/unauthenticated_bottom_sheet.dart';
import 'package:balacona/material/buttons/app_button.dart';
import 'package:balacona/material/media/app_image.dart';
import 'package:balacona/material/toast/app_toast.dart';
import 'package:balacona/material/widgets/riyal_price_text.dart';
import 'package:balacona/material/widgets/show_more_text.dart';
import 'package:balacona/src/common/presentation/card_container/card_container.dart';
import 'package:balacona/src/events/domain/entities/event_details_entity.dart';
import 'package:balacona/src/events/presentation/event_cart/event_cart_page.dart';
import 'package:balacona/src/events/presentation/event_details/event_details_cubit.dart';
import 'package:balacona/src/events/presentation/event_details/event_details_state.dart';
import 'package:balacona/src/providers/domain/entities/provider_details_entity.dart';
import 'package:balacona/src/providers/presentation/all_providers/widgets/dotted_divider.dart';
import 'package:balacona/src/providers/presentation/provider_details/provider_details_page.dart';
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:intl/intl.dart' as intl;
import 'package:responsive_framework/responsive_framework.dart';
import 'package:skeletonizer/skeletonizer.dart';

class EventDetailsPage extends StatefulWidget {
  static const String routeName = '/EventDetailsPage';
  final int id;
  const EventDetailsPage({
    super.key,
    required this.id,
  });

  @override
  State<EventDetailsPage> createState() => _EventDetailsPageState();
}

class _EventDetailsPageState extends State<EventDetailsPage> {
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
    return Container(
      color: Colors.white,
      child: SafeArea(
        child: BlocProvider(
          create: (context) => EventDetailsCubit()..getEventDetails(widget.id),
          child: BlocBuilder<EventDetailsCubit, EventDetailsState>(
            buildWhen: (previous, current) =>
                previous.getData != current.getData,
            builder: (context, state) {
              final model = state.getData.data ?? EventDetailsEntity.example;
              if (state.getData.isFailure) {
                return Scaffold(
                  body: AppFailWidget(
                    onRetry: () => context
                        .read<EventDetailsCubit>()
                        .getEventDetails(widget.id),
                  ),
                );
              }
              return Skeletonizer(
                enabled: state.getData.isLoading,
                child: Scaffold(
                  body: _PageBody(
                    eventDetailsEntity: model,
                  ),
                  bottomNavigationBar: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Row(
                      spacing: 10,
                      children: [
                        Expanded(
                          child: AppButton(
                            onPressed: () {
                              AppRouter.pushNamed(
                                EventCartPage.routeName,
                                arguments: context.read<EventDetailsCubit>(),
                              );
                            },
                            text: appLocalizer.bookEvent,
                          ),
                        ),
                        Bounce(
                          onTap: () => ShareUtils.shareUri(
                            model.shareUrl ?? "",
                          ),
                          child: Container(
                            constraints: const BoxConstraints(
                              minHeight: 56,
                              minWidth: 56,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.primary50,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            padding: const EdgeInsets.all(14),
                            child: Icon(
                              Icons.share_outlined,
                              color: AppColors.primary,
                              size: 20,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _PageBody extends StatelessWidget {
  final EventDetailsEntity eventDetailsEntity;
  const _PageBody({
    required this.eventDetailsEntity,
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
              eventDetailsEntity: eventDetailsEntity,
            ),
          ),
        ),
        DraggableScrollableSheet(
          builder: (ctx, controller) => _FullBodyPage(
            eventDetailsEntity: eventDetailsEntity,
            scrollController: controller,
          ),
          minChildSize: 0.69,
          initialChildSize: 0.69,
        ),
      ],
    );
  }
}

class _FullBodyPage extends StatelessWidget {
  final EventDetailsEntity eventDetailsEntity;
  final ScrollController scrollController;

  const _FullBodyPage({
    required this.eventDetailsEntity,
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
              borderRadius: const BorderRadiusDirectional.vertical(
                top: Radius.circular(20),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Bounce(
                    onTap: () {
                      AppRouter.push(
                        ProviderDetailsPage(
                          providerId: eventDetailsEntity.id,
                          mode: ProviderDisplayMode.centerMode,
                        ),
                      );
                    },
                    child: Row(
                      children: [
                        Flexible(
                          child: Text(
                            eventDetailsEntity.festivalProvider.name,
                            maxLines: 1,
                            style: TextStyles.semiBold14.copyWith(
                              color: Colors.white,
                              decoration: TextDecoration.underline,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                        const SizedBox(
                          width: 4,
                        ),
                        CircleAvatar(
                          backgroundColor: Colors.white,
                          radius: 8,
                          child: Icon(
                            Icons.arrow_forward,
                            color: AppColors.primary,
                            size: 8,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(
                  width: 30,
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
                      eventDetailsEntity.averageRating.toString(),
                      style: TextStyles.medium14.copyWith(
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(
                      width: 2,
                    ),
                    Text(
                      "(${eventDetailsEntity.rateCount} ${appLocalizer.rate})",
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
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  eventDetailsEntity.name,
                                  style: TextStyles.semiBold16,
                                ),
                              ),
                              Column(
                                children: [
                                  RiyalPriceText(
                                    price: eventDetailsEntity.price ?? "",
                                    priceTextStyle:
                                        TextStyles.semiBold17.copyWith(
                                      color: AppColors.secondary400,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 4,
                          ),
                          Padding(
                            padding: const EdgeInsets.all(12),
                            child: ExpandableText(
                              text: eventDetailsEntity.description,
                              textStyle: TextStyles.light14.copyWith(
                                color: AppColors.text2,
                              ),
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
                                    eventDetailsEntity.festivalDate,
                                  ),
                                ),
                              ),
                              Expanded(
                                child: _SimpleContainer(
                                    title: appLocalizer.entryTime,
                                    value:
                                        "${appLocalizer.from} ${eventDetailsEntity.startTime.toHHMMa} ${appLocalizer.to} ${eventDetailsEntity.endTime.toHHMMa}"),
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          Bounce(
                            onTap: () {
                              LaunchUrlUtils.openGoogleMapsApp(
                                latitude: eventDetailsEntity.lat,
                                longitude: eventDetailsEntity.lng,
                              );
                            },
                            child: _SimpleContainer(
                              title: appLocalizer.location,
                              value: eventDetailsEntity.address,
                              valueTextStyle: TextStyles.semiBold14.copyWith(
                                decoration: TextDecoration.underline,
                                decorationColor: AppColors.text,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: 12,
                    ),
                    _TermsOfUseTile(
                      terms: eventDetailsEntity.usagePolicy,
                    ),
                    const SizedBox(
                      height: 12,
                    ),
                    if (eventDetailsEntity.comments.isNotEmpty)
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
                                      allComments: eventDetailsEntity.comments,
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
                            if (eventDetailsEntity.comments.isNotEmpty)
                              SizedBox(
                                height: 100,
                                child: _CommentsPageView(
                                  allComments: eventDetailsEntity.comments
                                      .take(5)
                                      .toList(),
                                ),
                              ),
                            if (eventDetailsEntity.comments.isEmpty)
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
  final EventDetailsEntity eventDetailsEntity;
  const _ImageCarousel({
    required this.eventDetailsEntity,
  });

  @override
  State<_ImageCarousel> createState() => _ImageCarouselState();
}

class _ImageCarouselState extends State<_ImageCarousel> {
  List<String>? items;

  final PageController _controller = PageController();
  int currentPage = 0;
  Timer? _timer;
  late bool isFavorite;
  Tween<double> tween = Tween<double>(
    begin: 0.9,
    end: 1,
  );
  @override
  void initState() {
    super.initState();
    isFavorite = widget.eventDetailsEntity.isFavorite ?? false;
    items = [widget.eventDetailsEntity.image ?? ""];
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
    return Stack(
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
                PopScope(
                  canPop: false,
                  onPopInvokedWithResult: (didPop, t) {
                    if (!didPop &&
                        !context
                            .read<EventDetailsCubit>()
                            .state
                            .bookEvent
                            .isLoading) {
                      if (AppRouter.isFirst(context)) {
                        AppRouter.pushReplacementNamed(AppRoutes.home);
                      } else {
                        AppRouter.pop(data: isFavorite);
                      }
                    }
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      color: Colors.white.withAlpha(51),
                    ),
                    child: IconButton(
                      onPressed: () => Navigator.pop(
                        context,
                        isFavorite,
                      ),
                      icon: const Icon(
                        Icons.arrow_back,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                BlocListener<EventDetailsCubit, EventDetailsState>(
                  listenWhen: (previous, current) =>
                      previous.toggleFavorite != current.toggleFavorite,
                  listener: (context, state) {
                    if (state.toggleFavorite.isFailure) {
                      AppToasts.error(context,
                          message: state.toggleFavorite.failure?.message ??
                              appLocalizer.unexpectedError);
                    }
                    if (state.toggleFavorite.isSuccess) {
                      AppToasts.success(context,
                          message: state.toggleFavorite.data ??
                              appLocalizer.doneSuccessfully);
                    }
                  },
                  child: Bounce(
                    onTap: () {
                      setState(() {
                        isFavorite = !isFavorite;
                      });
                      context
                          .read<EventDetailsCubit>()
                          .toggleFavorite(widget.eventDetailsEntity.id);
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
                            "${widget.eventDetailsEntity.favoritesCount}",
                            style: TextStyles.regular14.copyWith(
                              color: AppColors.primary,
                            ),
                          ),
                          const SizedBox(
                            width: 4,
                          ),
                          Icon(
                            (isFavorite) ? Icons.bookmark : Icons.bookmark_border,
                            size: 16,
                            color: AppColors.primary,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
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
