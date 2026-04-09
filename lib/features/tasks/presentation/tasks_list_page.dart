import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:learning/core/core.dart';
import 'package:learning/features/tasks/tasks.dart';

@RoutePage()
class TasksListPage extends StatefulWidget {
  const TasksListPage({super.key, required this.topicId, required this.title});

  final int topicId;
  final String title;

  @override
  State<TasksListPage> createState() => _TasksListPageState();
}

class _TasksListPageState extends State<TasksListPage> {
  final _tasks = ValueNotifier<List<LearningTaskEntity>>([]);
  final _expanded = ValueNotifier<Set<int>>({});

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final items = await getIt<LearningTasksRepository>().getByTopicId(widget.topicId);
    _tasks.value = items;
  }

  @override
  void dispose() {
    _tasks.dispose();
    _expanded.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: ValueListenableBuilder(
        valueListenable: _tasks,
        builder: (context, tasks, child) {
          if (tasks.isEmpty) {
            return const EmptyState(title: 'Пока нет задач');
          }
          return ValueListenableBuilder(
            valueListenable: _expanded,
            builder: (context, expanded, child) {
              return ListView.separated(
                padding: const EdgeInsets.all(12),
                itemCount: tasks.length,
                separatorBuilder: (context, index) => const SizedBox(height: 10),
                itemBuilder: (context, i) {
                  final t = tasks[i];
                  final isOpen = expanded.contains(t.id);
                  return Card(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(child: Text(t.question, style: Theme.of(context).textTheme.titleMedium)),
                              IconButton(
                                tooltip: isOpen ? 'Скрыть' : 'Показать',
                                onPressed: () {
                                  final next = {...expanded};
                                  if (isOpen) {
                                    next.remove(t.id);
                                  } else {
                                    next.add(t.id);
                                  }
                                  _expanded.value = next;
                                },
                                icon: Icon(isOpen ? Icons.expand_less : Icons.expand_more),
                              ),
                            ],
                          ),
                          if (isOpen) ...[
                            const SizedBox(height: 8),
                            Text('Ответ: ${t.answer}', style: Theme.of(context).textTheme.bodyLarge),
                            const SizedBox(height: 8),
                            Text(t.solution, style: Theme.of(context).textTheme.bodyMedium),
                          ],
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}

