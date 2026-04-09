import 'package:learning/core/core.dart';
import 'package:learning/features/tasks/tasks.dart';
import 'package:learning/objectbox.g.dart';

class LearningTasksRepository {
  LearningTasksRepository(this._store, this._logger);

  final ObjectBoxStore _store;
  final AppLogger _logger;

  Future<List<LearningTaskEntity>> getByTopicId(int topicId) async {
    final q = _store.box<LearningTaskDto>().query(LearningTaskDto_.topicId.equals(topicId)).build();
    final items = q.find().map((e) => e.toEntity()).toList();
    q.close();
    _logger.info('tasks_get_by_topic', {'topicId': topicId, 'count': items.length});
    return items;
  }

  Future<void> upsertAll(List<LearningTaskEntity> entities) async {
    final dtos = entities.map(LearningTaskDto.fromEntity).toList();
    _store.box<LearningTaskDto>().putMany(dtos);
    _logger.info('tasks_upsert_all', {'count': dtos.length});
  }

  Future<bool> hasAny() async => _store.box<LearningTaskDto>().count() > 0;
}

