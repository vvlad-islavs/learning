import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:learning/core/core.dart';
import 'package:learning/features/encyclopedia/encyclopedia.dart';

@RoutePage()
class TasksTopicsPage extends StatefulWidget {
  const TasksTopicsPage({super.key, required this.subjectId, required this.subjectTitle});

  final int subjectId;
  final String subjectTitle;

  @override
  State<TasksTopicsPage> createState() => _TasksTopicsPageState();
}

class _TasksTopicsPageState extends State<TasksTopicsPage> {
  final _topics = ValueNotifier<List<TopicEntity>>([]);

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final items = await getIt<TopicsRepository>().getBySubjectId(widget.subjectId);
    _topics.value = items;
  }

  @override
  void dispose() {
    _topics.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.subjectTitle)),
      body: ValueListenableBuilder(
        valueListenable: _topics,
        builder: (context, topics, child) {
          if (topics.isEmpty) {
            return const EmptyState(title: 'Пока нет тем');
          }
          return ListView.separated(
            padding: const EdgeInsets.all(12),
            itemCount: topics.length,
            separatorBuilder: (context, index) => const SizedBox(height: 8),
            itemBuilder: (context, i) {
              final t = topics[i];
              return ListTile(
                tileColor: Theme.of(context).colorScheme.surfaceContainerHighest,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                title: Text(t.title),
                subtitle: Text(t.preview, maxLines: 2, overflow: TextOverflow.ellipsis),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.router.push(TasksListRoute(topicId: t.id, title: t.title)),
              );
            },
          );
        },
      ),
    );
  }
}

