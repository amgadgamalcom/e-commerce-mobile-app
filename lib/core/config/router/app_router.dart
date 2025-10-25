part of core;

GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();
final routeObserver = RouteHistoryObserver();

abstract base class AppRouter {
  const AppRouter._();

  static BuildContext get appContext => appNavigatorKey.currentContext!;

  static Future<T?> pushNamed<T extends Object?>(String name,
      {Object? arguments}) async {
    return await appNavigatorKey.currentState?.pushNamed<T?>(
      name,
      arguments: arguments,
    );
  }

  static Future<T?> pushReplacementNamed<T extends Object?>(String name,
      {Object? arguments}) async {
    return await appNavigatorKey.currentState?.pushReplacementNamed<T?, Object>(
      name,
      arguments: arguments,
    );
  }

  static Future<T?> pushReplacement<T extends Object?>(Widget widget,
      {Object? arguments}) async {
    return await appNavigatorKey.currentState?.pushReplacement<T?, Object>(
      MaterialPageRoute<T>(
        builder: (context) => widget,
      ),
    );
  }

  static Future<T?> push<T extends Object?>(Widget widget,
      {Object? arguments}) async {
    return await appNavigatorKey.currentState?.push<T?>(
      MaterialPageRoute<T>(
        builder: (context) => widget,
      ),
    );
  }

  static void pop<T extends Object?>({T? data}) async {
    if (Navigator.of(appContext).canPop()) {


    return Navigator.of(appContext).pop(
      data,
    );
    }
  }

  static void popUntil<T>({
    bool? Function(Route<dynamic> route)? predicate,
    bool rootNavigator = true,
    BuildContext? context,
  }) {
    Navigator.of(context ?? appContext, rootNavigator: rootNavigator).popUntil(
      (route) {
        if (predicate != null) {
          return predicate(route)!;
        }
        return route.isFirst;
      },
    );
  }

  static bool isFirst(BuildContext context) =>
      ModalRoute.of(context)?.isFirst ?? false;

  static String? get getCurrentRoute {
    String? currentRoute;
    appNavigatorKey.currentState?.popUntil((route) {
      currentRoute = route.settings.name;
      return true;
    });
    return currentRoute;
  }
}
