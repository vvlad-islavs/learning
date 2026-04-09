import 'package:auto_route/auto_route.dart';
import 'package:flutter/widgets.dart';
import 'package:learning/core/core.dart';

class AppRouterObserver extends AutoRouterObserver {
  AppRouterObserver(this._logger);

  final AppLogger _logger;

  @override
  void didPush(Route route, Route? previousRoute) {
    _logger.info('nav_push', {
      'route': route.settings.name,
      'prev': previousRoute?.settings.name,
    });
  }

  @override
  void didPop(Route route, Route? previousRoute) {
    _logger.info('nav_pop', {
      'route': route.settings.name,
      'prev': previousRoute?.settings.name,
    });
  }
}

