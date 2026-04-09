// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'app_router.dart';

/// generated route for
/// [EncyclopediaSubjectsPage]
class EncyclopediaSubjectsRoute extends PageRouteInfo<void> {
  const EncyclopediaSubjectsRoute({List<PageRouteInfo>? children})
    : super(EncyclopediaSubjectsRoute.name, initialChildren: children);

  static const String name = 'EncyclopediaSubjectsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const EncyclopediaSubjectsPage();
    },
  );
}

/// generated route for
/// [SettingsPage]
class SettingsRoute extends PageRouteInfo<void> {
  const SettingsRoute({List<PageRouteInfo>? children})
    : super(SettingsRoute.name, initialChildren: children);

  static const String name = 'SettingsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SettingsPage();
    },
  );
}

/// generated route for
/// [StartPage]
class StartRoute extends PageRouteInfo<void> {
  const StartRoute({List<PageRouteInfo>? children})
    : super(StartRoute.name, initialChildren: children);

  static const String name = 'StartRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const StartPage();
    },
  );
}

/// generated route for
/// [TasksListPage]
class TasksListRoute extends PageRouteInfo<TasksListRouteArgs> {
  TasksListRoute({
    Key? key,
    required int topicId,
    required String title,
    List<PageRouteInfo>? children,
  }) : super(
         TasksListRoute.name,
         args: TasksListRouteArgs(key: key, topicId: topicId, title: title),
         initialChildren: children,
       );

  static const String name = 'TasksListRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<TasksListRouteArgs>();
      return TasksListPage(
        key: args.key,
        topicId: args.topicId,
        title: args.title,
      );
    },
  );
}

class TasksListRouteArgs {
  const TasksListRouteArgs({
    this.key,
    required this.topicId,
    required this.title,
  });

  final Key? key;

  final int topicId;

  final String title;

  @override
  String toString() {
    return 'TasksListRouteArgs{key: $key, topicId: $topicId, title: $title}';
  }
}

/// generated route for
/// [TasksSubjectsPage]
class TasksSubjectsRoute extends PageRouteInfo<void> {
  const TasksSubjectsRoute({List<PageRouteInfo>? children})
    : super(TasksSubjectsRoute.name, initialChildren: children);

  static const String name = 'TasksSubjectsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const TasksSubjectsPage();
    },
  );
}

/// generated route for
/// [TasksTopicsPage]
class TasksTopicsRoute extends PageRouteInfo<TasksTopicsRouteArgs> {
  TasksTopicsRoute({
    Key? key,
    required int subjectId,
    required String subjectTitle,
    List<PageRouteInfo>? children,
  }) : super(
         TasksTopicsRoute.name,
         args: TasksTopicsRouteArgs(
           key: key,
           subjectId: subjectId,
           subjectTitle: subjectTitle,
         ),
         initialChildren: children,
       );

  static const String name = 'TasksTopicsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<TasksTopicsRouteArgs>();
      return TasksTopicsPage(
        key: args.key,
        subjectId: args.subjectId,
        subjectTitle: args.subjectTitle,
      );
    },
  );
}

class TasksTopicsRouteArgs {
  const TasksTopicsRouteArgs({
    this.key,
    required this.subjectId,
    required this.subjectTitle,
  });

  final Key? key;

  final int subjectId;

  final String subjectTitle;

  @override
  String toString() {
    return 'TasksTopicsRouteArgs{key: $key, subjectId: $subjectId, subjectTitle: $subjectTitle}';
  }
}

/// generated route for
/// [TopicDetailsPage]
class TopicDetailsRoute extends PageRouteInfo<TopicDetailsRouteArgs> {
  TopicDetailsRoute({
    Key? key,
    required int topicId,
    required String title,
    List<PageRouteInfo>? children,
  }) : super(
         TopicDetailsRoute.name,
         args: TopicDetailsRouteArgs(key: key, topicId: topicId, title: title),
         initialChildren: children,
       );

  static const String name = 'TopicDetailsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<TopicDetailsRouteArgs>();
      return TopicDetailsPage(
        key: args.key,
        topicId: args.topicId,
        title: args.title,
      );
    },
  );
}

class TopicDetailsRouteArgs {
  const TopicDetailsRouteArgs({
    this.key,
    required this.topicId,
    required this.title,
  });

  final Key? key;

  final int topicId;

  final String title;

  @override
  String toString() {
    return 'TopicDetailsRouteArgs{key: $key, topicId: $topicId, title: $title}';
  }
}

/// generated route for
/// [TopicsPage]
class TopicsRoute extends PageRouteInfo<TopicsRouteArgs> {
  TopicsRoute({
    Key? key,
    required int subjectId,
    required String subjectTitle,
    List<PageRouteInfo>? children,
  }) : super(
         TopicsRoute.name,
         args: TopicsRouteArgs(
           key: key,
           subjectId: subjectId,
           subjectTitle: subjectTitle,
         ),
         initialChildren: children,
       );

  static const String name = 'TopicsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<TopicsRouteArgs>();
      return TopicsPage(
        key: args.key,
        subjectId: args.subjectId,
        subjectTitle: args.subjectTitle,
      );
    },
  );
}

class TopicsRouteArgs {
  const TopicsRouteArgs({
    this.key,
    required this.subjectId,
    required this.subjectTitle,
  });

  final Key? key;

  final int subjectId;

  final String subjectTitle;

  @override
  String toString() {
    return 'TopicsRouteArgs{key: $key, subjectId: $subjectId, subjectTitle: $subjectTitle}';
  }
}
