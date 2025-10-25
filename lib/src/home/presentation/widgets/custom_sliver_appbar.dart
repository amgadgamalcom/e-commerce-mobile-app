part of '../home_page.dart';

class _CustomSliverAppbar extends StatefulWidget {
  const _CustomSliverAppbar();

  @override
  State<_CustomSliverAppbar> createState() => _CustomSliverAppbarState();
}

class _CustomSliverAppbarState extends State<_CustomSliverAppbar>
    with SingleTickerProviderStateMixin {
  bool bannerShouldBeHidden = false;
  late AnimationController _controller;
  late Animation<double> _heightAnimation;

  static const double expandedHeightWithBanner = 304;
  static const double expandedHeightWithoutBanner = 140;

  @override
  void initState() {
    super.initState();
    if (!AppAuthenticationBloc.of(context).isGuest) {
      context.read<CartCubit>().loadCartData();
    }
    context.read<HomeCubit>().getHomeData();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
    _heightAnimation = Tween<double>(
      begin: expandedHeightWithBanner,
      end: expandedHeightWithBanner,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _animateHeight(bool hideBanner) {
    final double target =
        hideBanner ? expandedHeightWithoutBanner : expandedHeightWithBanner;
    _heightAnimation = Tween<double>(
      begin: _heightAnimation.value,
      end: target,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
    _controller.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _heightAnimation,
      builder: (context, child) {
        return SliverAppBar(
          collapsedHeight: 120,
          toolbarHeight: 120,
          pinned: true,
          expandedHeight: _heightAnimation.value,
          flexibleSpace: LayoutBuilder(
            builder: (context, constraints) {
              final bool isCollapsed = (constraints.biggest.height <= 320);
              return SafeArea(
                child: Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.vertical(
                      bottom: Radius.circular(12),
                    ),
                    image: DecorationImage(
                      image: AssetImage(AppImages.appbarBackground),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      FlexibleSpaceBar(
                        expandedTitleScale: 1,
                        title: Row(
                          children: [
                            Expanded(
                              child: LoggedUserCheckerWidget(
                                guestWidget: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text.rich(
                                      TextSpan(
                                        children: [
                                          TextSpan(
                                            text: appLocalizer.welcome,
                                            style:
                                                TextStyles.regular16.copyWith(
                                              color: AppColors.textInverted,
                                            ),
                                          ),
                                          TextSpan(
                                            text: appLocalizer.guest,
                                            style: TextStyles.bold16.copyWith(
                                              color: AppColors.textInverted,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text.rich(
                                      TextSpan(
                                        children: [
                                          TextSpan(
                                            text: "${appLocalizer.welcomeTo} ",
                                            style:
                                                TextStyles.regular16.copyWith(
                                              color: AppColors.textInverted,
                                            ),
                                          ),
                                          TextSpan(
                                            text: appLocalizer.appName,
                                            style: TextStyles.bold16.copyWith(
                                              color: AppColors.textInverted,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                loggedBuilder: (user) => Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text.rich(
                                      TextSpan(
                                        children: [
                                          TextSpan(
                                            text: appLocalizer.welcome,
                                            style:
                                                TextStyles.regular16.copyWith(
                                              color: AppColors.textInverted,
                                            ),
                                          ),
                                          TextSpan(
                                            text: user.name.substring(
                                              0,
                                              (user.name.contains(" ")
                                                  ? user.name.indexOf(" ")
                                                  : user.name.length),
                                            ),
                                            style: TextStyles.bold16.copyWith(
                                              color: AppColors.textInverted,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Row(
                                      children: [
                                        Icon(
                                          Iconsax.location,
                                          color: AppColors.textInverted,
                                          size: 14,
                                        ),
                                        const SizedBox(width: 4),
                                        const LocationNameText(),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            BlocBuilder<CartCubit, CartCubitState>(
                              builder: (context, state) {
                                return IconButton(
                                  style: ButtonStyle(
                                    side: WidgetStateProperty.all(
                                      const BorderSide(
                                        color:
                                            Color.fromARGB(77, 253, 253, 253),
                                      ),
                                    ),
                                    backgroundColor: WidgetStateProperty.all(
                                      const Color.fromARGB(50, 253, 253, 253),
                                    ),
                                  ),
                                  onPressed: () =>
                                      AppAuthenticationBloc.of(context).isGuest
                                          ? GuestBottomSheet.show(context)
                                          : AppRouter.pushNamed(
                                              CartPage.routeName,
                                            ),
                                  icon: Badge(
                                    offset: const Offset(0, 0),
                                    label: Text(
                                      AppAuthenticationBloc.of(context).isGuest
                                          ? '0'
                                          : state.getCartData.data?.cartCount
                                                  .toString() ??
                                              '0',
                                      style: TextStyles.bold10.copyWith(
                                        color: AppColors.textInverted,
                                      ),
                                    ),
                                    backgroundColor: AppColors.secondary400,
                                    isLabelVisible:
                                        AppAuthenticationBloc.of(context)
                                                .isGuest
                                            ? false
                                            : (state.getCartData.data
                                                        ?.cartCount ??
                                                    0) >
                                                0,
                                    alignment: AlignmentDirectional.topStart,
                                    child: Icon(
                                      Iconsax.bag_2,
                                      color: AppColors.textInverted,
                                    ),
                                  ),
                                );
                              },
                            ),
                            const SizedBox(width: 12),
                            BlocProvider(
                              create: (context) => notificationsCubitInit(),
                              child: BlocBuilder<NotificationsCubit,
                                  NotificationsState>(
                                builder: (context, state) {
                                  return IconButton(
                                    style: ButtonStyle(
                                      side: WidgetStateProperty.all(
                                        const BorderSide(
                                          color:
                                              Color.fromARGB(77, 253, 253, 253),
                                        ),
                                      ),
                                      backgroundColor: WidgetStateProperty.all(
                                        const Color.fromARGB(50, 253, 253, 253),
                                      ),
                                    ),
                                    onPressed: () =>
                                        AppAuthenticationBloc.of(context)
                                                .isGuest
                                            ? GuestBottomSheet.show(context)
                                            : AppRouter.pushNamed(
                                                AppRoutes.notificationsPage,
                                                arguments: context
                                                    .read<NotificationsCubit>(),
                                              ),
                                    icon: Badge(
                                      isLabelVisible:
                                          (state.notificationsCountState.data ??
                                                  0) >
                                              0,
                                      alignment: AlignmentDirectional.topStart,
                                      child: Icon(
                                        Iconsax.notification,
                                        color: AppColors.textInverted,
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                        titlePadding: EdgeInsets.only(
                          left: isCollapsed ? 16 : 20,
                          right: isCollapsed ? 16 : 20,
                          bottom: isCollapsed ? 0 : 20,
                          top: isCollapsed ? 16 : 0,
                        ),
                      ),
                      BlocConsumer<HomeCubit, HomeState>(
                        listenWhen: (previous, current) =>
                            previous.banners != current.banners,
                        listener: (context, state) {
                          final shouldHide = state.banners.isSuccess &&
                              state.banners.data?.isEmpty == true;
                          if (shouldHide != bannerShouldBeHidden) {
                            setState(() {
                              bannerShouldBeHidden = shouldHide;
                              _animateHeight(shouldHide);
                            });
                          }
                        },
                        builder: (context, state) {
                          return BannerFragmentWidget(
                            isCollapsed: bannerShouldBeHidden ||
                                isCollapsed ||
                                state.banners.isFailure,
                            isLoading: state.banners.isLoading,
                            banners: state.banners.data ??
                                [
                                  BannerEntity.example,
                                  BannerEntity.example,
                                ],
                          );
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }

  NotificationsCubit notificationsCubitInit() {
    if (!AppAuthenticationBloc.of(context).isGuest) {
      return NotificationsCubit()..getNotifications(1);
    } else {
      return NotificationsCubit();
    }
  }
}

class BannerFragmentWidget extends StatefulWidget {
  final bool isCollapsed;
  final List<BannerEntity> banners;
  final bool isLoading;
  const BannerFragmentWidget({
    super.key,
    required this.isCollapsed,
    required this.banners,
    required this.isLoading,
  });

  @override
  State<BannerFragmentWidget> createState() => _BannerFragmentWidgetState();
}

class _BannerFragmentWidgetState extends State<BannerFragmentWidget> {
  final PageController pageController = PageController();
  int currentPage = 0;
  Timer? _timer;
  @override
  void initState() {
    super.initState();
    pageController.addListener(() {
      final page = pageController.page?.round() ?? 0;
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
      if (currentPage < widget.banners.length - 1) {
        currentPage++;
      } else {
        currentPage = 0;
      }
      pageController.animateToPage(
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
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      height: widget.isCollapsed ? 0 : 150,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 150),
        opacity: widget.isCollapsed ? 0 : 1,
        child: Stack(
          children: [
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: AppColors.textInverted,
                border: Border.all(
                  color: AppColors.textInverted,
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: PageView.builder(
                  controller: pageController,
                  itemCount: widget.banners.length,
                  itemBuilder: (context, index) => Skeletonizer(
                    enabled: widget.isLoading,
                    child: Stack(
                      children: [
                        Positioned.fill(
                          child: AppImage(path: widget.banners[index].image),
                        ),
                        Positioned.fill(
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              gradient: LinearGradient(
                                begin: Alignment.bottomCenter,
                                end: Alignment.topCenter,
                                colors: [
                                  Colors.transparent,
                                  Colors.black.withAlpha(178),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Positioned.directional(
                          textDirection: Directionality.of(context),
                          top: 20,
                          start: 20,
                          child: SizedBox(
                            width: 190,
                            child: Text(
                              widget.banners[index].title,
                              style: TextStyles.semiBold20.copyWith(
                                color: AppColors.textInverted,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Transform.translate(
                offset: const Offset(0, 5),
                child: Center(
                  child: Container(
                    constraints: BoxConstraints(
                      maxWidth: MediaQuery.of(context).size.width * 0.85,
                      maxHeight: 150,
                    ),
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: AppColors.textInverted,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      alignment: WrapAlignment.center,
                      children: List.generate(
                        widget.banners.length,
                        (i) => ClipRRect(
                          borderRadius:
                              BorderRadius.circular(currentPage == i ? 12 : 5),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            height: 5,
                            width: currentPage == i ? 12 : 5,
                            color: currentPage == i
                                ? AppColors.primary
                                : AppColors.primary300,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
