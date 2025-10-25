// FILEPATH: /Users/macos1/Desktop/flutter_projects/balacona/lib/src/main_page/presentation/main_page.dart

import 'package:balacona/core/core.dart';
import 'package:balacona/material/auth_states/unauthenticated_bottom_sheet.dart';
import 'package:balacona/material/media/svg_icon.dart';
import 'package:balacona/material/toast/app_toast.dart';
import 'package:balacona/src/events/presentation/all_events/events_page.dart';
import 'package:balacona/src/home/domain/entities/main_page_tab_entity.dart';
import 'package:balacona/src/home/presentation/home_cubit.dart';
import 'package:balacona/src/home/presentation/home_page.dart';
import 'package:balacona/src/home/presentation/home_state.dart';
import 'package:balacona/src/more/more_page.dart';
import 'package:balacona/src/offers/presentation/all_offers/offers_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});
  @override
  MainPageState createState() => MainPageState();
}

class MainPageState extends State<MainPage> with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _radiusAnimation;
  late Animation<double> _indicatorAnimation;
  DateTime? lastPressed;

  late List<MainPageTabEntity> allPages;
  void _addUnAuthenticatedListener() {
    UnAuthenticatedInterceptor.instance.addListener(
      () {
        UnAuthenticatedBottomSheet.show();
      },
    );
  }

  @override
  void initState() {
    super.initState();
    context.read<HomeCubit>().changeCurrentPageIndex(0);
    startAnimation();
    _addUnAuthenticatedListener();
  }

  void startAnimation() {
    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    _radiusAnimation = Tween<double>(
      begin: 0.0,
      end: 1,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.linear,
      reverseCurve: Curves.linear,
    ));

    _indicatorAnimation = Tween<double>(
      begin: 0,
      end: 6,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.bounceInOut,
      reverseCurve: Curves.bounceInOut,
    ));

    _controller.forward();
  }

  @override
  void didChangeDependencies() {
    allPages = [
      MainPageTabEntity(
        index: 0,
        name: appLocalizer.home,
        icon: AppIcons.homeTabIc,
        activeIcon: AppIcons.homeTabActiveIc,
        child: const HomePage(),
      ),
      MainPageTabEntity(
        index: 1,
        name: appLocalizer.eventsBooking,
        icon: AppIcons.eventsTabIc,
        activeIcon: AppIcons.eventsTabActiveIc,
        child: const EventsPage(),
      ),
      MainPageTabEntity(
        index: 2,
        name: appLocalizer.offers,
        icon: AppIcons.offersTabIc,
        activeIcon: AppIcons.offersTabActiveIc,
        child: const OffersPage(),
      ),
      MainPageTabEntity(
        index: 3,
        name: appLocalizer.more,
        icon: AppIcons.moreTabIc,
        activeIcon: AppIcons.moreTabActiveIc,
        child: const MorePage(),
      ),
    ];
    super.didChangeDependencies();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (ctx, state) {
        return PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, result) async {
            if (didPop) return;
            if (AppAuthenticationBloc.of(context).isGuest) {
              AppAuthenticationBloc.of(context).add(LoggedOutEvent());
              return;
            }
            final now = DateTime.now();
            if (lastPressed == null ||
                now.difference(lastPressed!) > const Duration(seconds: 2)) {
              lastPressed = now;
              AppToasts.hint(context, message: appLocalizer.pressBackAgain);
            } else {
              SystemNavigator.pop();
            }
          },
          child: Scaffold(
            body: IndexedStack(
              index: state.currentPage,
              children: List.generate(allPages.length, (index) {
                final isVisible = index == state.currentPage;
                return TickerMode(
                  enabled: isVisible,
                  child: AnimatedBuilder(
                    animation: _radiusAnimation,
                    builder: (context, child) => ClipPath(
                      clipper: CircleRevealClipper(
                        radius: _radiusAnimation.value *
                            (screenSize.height + screenSize.width),
                      ),
                      child: child,
                    ),
                    child: allPages[index].child,
                  ),
                );
              }),
            ),
            bottomNavigationBar: _CustomNavBar(
              allPage: allPages,
              onTapClicked: (ctx, index) =>
                  _onTabTapped(ctx, state.currentPage, index),
              indicatorAnimation: _indicatorAnimation,
              currentPage: allPages[state.currentPage],
            ),
          ),
        );
      },
    );
  }

  void _onTabTapped(BuildContext ctx, int currentIdnex, int index) async {
    if (currentIdnex != index) {
      await _controller.reverse();
      if (ctx.mounted) {
        ctx.read<HomeCubit>().changeCurrentPageIndex(index);
      }
      _controller.forward();
    }
  }
}

class CircleRevealClipper extends CustomClipper<Path> {
  final double radius;
  CircleRevealClipper({required this.radius});
  @override
  Path getClip(Size size) {
    final path = Path();
    path.addOval(
      Rect.fromCircle(
        center: const Offset(0, 0),
        radius: radius,
      ),
    );
    return path;
  }

  @override
  bool shouldReclip(covariant CircleRevealClipper oldClipper) =>
      oldClipper.radius != radius;
}

class _CustomNavBar extends StatelessWidget {
  const _CustomNavBar({
    required this.allPage,
    required this.onTapClicked,
    required this.indicatorAnimation,
    required this.currentPage,
  }) : super();
  final List<MainPageTabEntity> allPage;
  final Animation<double> indicatorAnimation;
  final Function(BuildContext ctx, int index) onTapClicked;
  final MainPageTabEntity currentPage;
  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      key: UniqueKey(),
      type: BottomNavigationBarType.fixed,
      currentIndex: currentPage.index,
      onTap: (i) => onTapClicked(context, i),
      selectedItemColor: AppColors.primary,
      selectedLabelStyle: TextStyles.medium14,
      unselectedLabelStyle: TextStyles.regular14,
      unselectedItemColor: AppColors.primary200,
      showUnselectedLabels: true,
      items: allPage
          .map(
            (e) => BottomNavigationBarItem(
              icon: Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Stack(
                  children: [
                    Positioned(
                      top: 0,
                      left: 6,
                      child: Transform.translate(
                        offset: const Offset(0, -18),
                        child: AnimatedBuilder(
                          animation: indicatorAnimation,
                          builder: (ctx, v) => Container(
                            width: 12,
                            height: currentPage.index == e.index
                                ? indicatorAnimation.value
                                : 0,
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius: const BorderRadius.vertical(
                                bottom: Radius.circular(10),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    IndexedStack(
                      index: currentPage.index == e.index ? 1 : 0,
                      children: [
                        AppSvgIcon(
                          path: e.icon,
                        ),
                        AppSvgIcon(
                          path: e.activeIcon,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              label: e.name,
            ),
          )
          .toList(),
    );
  }
}
