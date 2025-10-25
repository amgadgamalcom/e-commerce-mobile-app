import 'package:balacona/core/config/router/app_routes.dart';
import 'package:flutter/material.dart';

class RouteHistoryObserver extends NavigatorObserver {
  final List<Route<dynamic>> history = [];

  @override
  void didPush(Route route, Route? previousRoute) {
    history.add(route);
  }

  @override
  void didPop(Route route, Route? previousRoute) {
    history.remove(route);
  }

  @override
  void didRemove(Route route, Route? previousRoute) {
    history.remove(route);
  }

  @override
  void didReplace({Route? newRoute, Route? oldRoute}) {
    final index = history.indexOf(oldRoute!);
    history[index] = newRoute!;
  }

  bool isDeepLinked() {
    return history.first.settings.name != AppRoutes.home;
  }
}
