import 'package:learning/core/core.dart';
import 'package:learning/features/encyclopedia/encyclopedia.dart';
import 'package:learning/objectbox.g.dart';

class TopicsRepository {
  TopicsRepository(this._store, this._logger);

  final ObjectBoxStore _store;
  final AppLogger _logger;

  Future<List<TopicEntity>> getBySubjectId(int subjectId) async {
    final q = _store.box<TopicDto>().query(TopicDto_.subjectId.equals(subjectId)).build();
    final items = q.find().map((e) => e.toEntity()).toList();
    q.close();
    _logger.info('topics_get_by_subject', {'subjectId': subjectId, 'count': items.length});
    return items;
  }

  Future<TopicEntity?> getById(int id) async {
    final dto = _store.box<TopicDto>().get(id);
    return dto?.toEntity();
  }

  Future<void> upsertAll(List<TopicEntity> entities) async {
    final dtos = entities.map(TopicDto.fromEntity).toList();
    _store.box<TopicDto>().putMany(dtos);
    _logger.info('topics_upsert_all', {'count': dtos.length});
  }

  Future<bool> hasAny() async => _store.box<TopicDto>().count() > 0;
}

