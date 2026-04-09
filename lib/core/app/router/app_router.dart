import 'package:flutter/widgets.dart';
import 'package:auto_route/auto_route.dart';
import 'package:learning/features/features.dart';

part 'app_router.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Page,Route')
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
        AutoRoute(page: StartRoute.page, initial: true),
        AutoRoute(page: EncyclopediaSubjectsRoute.page),
        AutoRoute(page: TopicsRoute.page),
        AutoRoute(page: TopicDetailsRoute.page),
        AutoRoute(page: TasksSubjectsRoute.page),
        AutoRoute(page: TasksTopicsRoute.page),
        AutoRoute(page: TasksListRoute.page),
        AutoRoute(page: SettingsRoute.page),
      ];
}

