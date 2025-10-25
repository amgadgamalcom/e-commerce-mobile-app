import 'package:balacona/material/spin_kit_loading_widget.dart';
import 'package:balacona/src/cart/presentation/cart_cubit.dart';
import 'package:balacona/src/events/presentation/all_events/events_cubit.dart';
import 'package:balacona/src/home/presentation/home_cubit.dart';
import 'package:balacona/src/main_page/main_page.dart';
import 'package:balacona/src/offers/presentation/all_offers/offers_cubit.dart';
import 'package:balacona/src/orders/presentation/all_orders/all_orders_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:balacona/core/config/router/app_routes.dart';
import 'package:balacona/core/config/router/app_routes_generator.dart';
import 'package:balacona/core/core.dart';
import 'package:balacona/src/common/presentation/onboarding/onboarding_page.dart';
import 'package:responsive_framework/responsive_framework.dart';
import '../../core/di/di.dart';
import '../../core/base/localization/l10n/app_localizations.dart';
import 'src/authentication/presentation/shared/main_auth_page.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final _navigatorKey = GlobalKey<NavigatorState>();

  @override
  void initState() {
    super.initState();
  }

  @override
  void didChangeDependencies() {
    appNavigatorKey = _navigatorKey;
    super.didChangeDependencies();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => AppLanguageCubit()..init()),
        BlocProvider(
          create: (context) => AppAuthenticationBloc()..add(AppStartedEvent()),
        ),
        BlocProvider(create: (context) => CartCubit()),
        BlocProvider(create: (context) => HomeCubit()),
        BlocProvider(create: (context) => OffersDataCubit()),
        BlocProvider(create: (context) => EventsCubit()),
        BlocProvider(create: (context) => AllOrdersCubit()),
        BlocProvider(create: (context) => OffersStatusCubit()),
      ],
      child: BlocBuilder<AppLanguageCubit, AppLanguageState>(
        builder: (context, state) {
          return GestureDetector(
            onTap: () {
              if (FocusManager.instance.primaryFocus?.hasPrimaryFocus == true) {
                SystemChannels.textInput.invokeMethod('TextInput.hide');
              }
            },
            child: MaterialApp(
              // key: ValueKey(state.langCode.value),
              title: appLocalizer.appName,
              navigatorObservers: [routeObserver],
              navigatorKey: _navigatorKey,
              debugShowCheckedModeBanner: false,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              locale: state.langCode.local,
              // themeMode: ThemeMode.light,
              theme: AppColors.theme,
              // darkTheme: const DarkTheme().theme,
              builder: (ctx, child) {
                injector<LocalizationContainer>().setLocalizer(ctx);
                return Overlay(
                  initialEntries: [
                    OverlayEntry(
                      builder: (cx) => ResponsiveBreakpoints.builder(
                        child: child ?? const SizedBox.shrink(),
                        breakpoints: const [
                          Breakpoint(start: 0, end: 450, name: MOBILE),
                          Breakpoint(start: 451, end: 800, name: TABLET),
                          Breakpoint(start: 801, end: 1920, name: DESKTOP),
                          Breakpoint(
                              start: 1921, end: double.infinity, name: '4K'),
                        ],
                      ),
                    )
                  ],
                );
              },
              initialRoute: AppRoutes.home,
              onGenerateRoute: AppRoutesGenerator.generateRoute,
              onUnknownRoute: AppRoutesGenerator.errorRoute,
              onGenerateInitialRoutes: (String initialRoute) {
                return [
                  AppRoutesGenerator.generateRoute(
                    RouteSettings(name: initialRoute),
                  )
                ];
              },
            ),
          );
        },
      ),
    );
  }
}

class BuilderScreen extends StatelessWidget {
  const BuilderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppAuthenticationBloc, AppAuthenticationState>(
      builder: (context, state) {
        final Widget root;
        if (state is AuthUnauthenticated) {
          root = const OnboardingPage();
        } else if (state is AuthLogInPageState || state is AuthLogOutState) {
          root = const MainAuthPage();
        } else if (state is AuthAuthenticatedState || state is GuestState) {
          root = const MainPage();
        } else {
          root = Container(
            color: AppColors.backgroundColor,
            child: const Center(
              child: SpinKitLoadingWidget(),
            ),
          );
        }
        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 400),
          key: ValueKey(state.hashCode),
          child: Container(
            color: Colors.white,
            key: ValueKey(state.hashCode),
            child: root,
          ),
        );
      },
    );
  }
}
