import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:learning/core/core.dart';
import 'package:learning/features/encyclopedia/encyclopedia.dart';

@RoutePage()
class TasksSubjectsPage extends StatefulWidget {
  const TasksSubjectsPage({super.key});

  @override
  State<TasksSubjectsPage> createState() => _TasksSubjectsPageState();
}

class _TasksSubjectsPageState extends State<TasksSubjectsPage> {
  final _subjects = ValueNotifier<List<SubjectEntity>>([]);

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final items = await getIt<SubjectsRepository>().getAll();
    _subjects.value = items;
  }

  @override
  void dispose() {
    _subjects.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Задачи')),
      body: ValueListenableBuilder(
        valueListenable: _subjects,
        builder: (context, subjects, child) {
          if (subjects.isEmpty) {
            return const EmptyState(title: 'Пока нет предметов');
          }
          return ListView.separated(
            padding: const EdgeInsets.all(12),
            itemCount: subjects.length,
            separatorBuilder: (context, index) => const SizedBox(height: 8),
            itemBuilder: (context, i) {
              final s = subjects[i];
              return ListTile(
                tileColor: Theme.of(context).colorScheme.surfaceContainerHighest,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                title: Text(s.title),
                subtitle: Text(s.description, maxLines: 2, overflow: TextOverflow.ellipsis),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.router.push(TasksTopicsRoute(subjectId: s.id, subjectTitle: s.title)),
              );
            },
          );
        },
      ),
    );
  }
}

