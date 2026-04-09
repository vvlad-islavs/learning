import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:learning/core/core.dart';
import 'package:learning/features/encyclopedia/encyclopedia.dart';

@RoutePage()
class EncyclopediaSubjectsPage extends StatefulWidget {
  const EncyclopediaSubjectsPage({super.key});

  @override
  State<EncyclopediaSubjectsPage> createState() => _EncyclopediaSubjectsPageState();
}

class _EncyclopediaSubjectsPageState extends State<EncyclopediaSubjectsPage> {
  final _subjects = ValueNotifier<List<SubjectEntity>>([]);
  final _filter = ValueNotifier<Set<SubjectType>>({});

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
    _filter.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Энциклопедия'),
        actions: [
          IconButton(
            tooltip: 'Фильтр',
            onPressed: _openFilter,
            icon: const Icon(Icons.filter_alt_outlined),
          ),
        ],
      ),
      body: ValueListenableBuilder(
        valueListenable: _subjects,
        builder: (context, subjects, child) {
          if (subjects.isEmpty) {
            return const EmptyState(title: 'Пока нет предметов');
          }
          return ValueListenableBuilder(
            valueListenable: _filter,
            builder: (context, filter, child) {
              final filtered = filter.isEmpty ? subjects : subjects.where((s) => filter.contains(s.type)).toList();
              return LayoutBuilder(
                builder: (context, c) {
                  final w = c.maxWidth;
                  final cols = w >= 900 ? 4 : (w >= 600 ? 3 : 2);
                  return GridView.builder(
                    padding: const EdgeInsets.all(12),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: cols,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      // Slightly taller tiles to avoid text overflow on small screens / large text scale.
                      childAspectRatio: cols >= 3 ? 1.05 : 0.95,
                    ),
                    itemCount: filtered.length,
                    itemBuilder: (context, i) {
                      final s = filtered[i];
                      return _SubjectTile(
                        subject: s,
                        onTap: () => context.router.push(TopicsRoute(subjectId: s.id, subjectTitle: s.title)),
                      );
                    },
                  );
                },
              );
            },
          );
        },
      ),
    );
  }

  Future<void> _openFilter() async {
    final current = _filter.value;
    final next = await showModalBottomSheet<Set<SubjectType>>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) => _FilterSheet(selected: current),
    );
    if (next != null) _filter.value = next;
  }
}

class _SubjectTile extends StatelessWidget {
  const _SubjectTile({required this.subject, required this.onTap});

  final SubjectEntity subject;
  final VoidCallback onTap;

  IconData get _icon => switch (subject.type) {
        SubjectType.math => Icons.functions,
        SubjectType.physics => Icons.bolt,
        SubjectType.chemistry => Icons.science,
        SubjectType.biology => Icons.eco,
        SubjectType.history => Icons.account_balance,
      };

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(_icon, size: 28),
              const SizedBox(height: 10),
              Text(
                subject.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 6),
              Expanded(
                child: ClipRect(
                  child: Text(
                    subject.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FilterSheet extends StatefulWidget {
  const _FilterSheet({required this.selected});

  final Set<SubjectType> selected;

  @override
  State<_FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends State<_FilterSheet> {
  late final ValueNotifier<Set<SubjectType>> _local = ValueNotifier({...widget.selected});

  @override
  void dispose() {
    _local.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.7,
      minChildSize: 0.35,
      maxChildSize: 0.95,
      expand: false,
      builder: (context, scrollController) {
        return SafeArea(
          child: Material(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 6, 12, 12),
              child: ValueListenableBuilder(
                valueListenable: _local,
                builder: (context, selected, child) {
                  return Column(
                    children: [
                      Row(
                        children: [
                          Text('Фильтр', style: Theme.of(context).textTheme.titleMedium),
                          const Spacer(),
                          TextButton(
                            onPressed: () => _local.value = <SubjectType>{},
                            child: const Text('Сброс'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Expanded(
                        child: ListView(
                          controller: scrollController,
                          children: [
                            for (final t in SubjectType.values)
                              CheckboxListTile(
                                value: selected.contains(t),
                                title: Text(t.title),
                                onChanged: (v) {
                                  final next = {...selected};
                                  if (v ?? false) {
                                    next.add(t);
                                  } else {
                                    next.remove(t);
                                  }
                                  _local.value = next;
                                },
                              ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 6),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton(
                          onPressed: () => Navigator.of(context).pop(selected),
                          child: const Text('Применить'),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        );
      },
    );
  }
}

