import 'package:learning/core/core.dart';
import 'package:learning/features/encyclopedia/encyclopedia.dart';

class SubjectsRepository {
  SubjectsRepository(this._store, this._logger);

  final ObjectBoxStore _store;
  final AppLogger _logger;

  Future<List<SubjectEntity>> getAll() async {
    final items = _store.box<SubjectDto>().getAll().map((e) => e.toEntity()).toList();
    _logger.info('subjects_get_all', {'count': items.length});
    return items;
  }

  Future<void> upsertAll(List<SubjectEntity> entities) async {
    final dtos = entities.map(SubjectDto.fromEntity).toList();
    _store.box<SubjectDto>().putMany(dtos);
    _logger.info('subjects_upsert_all', {'count': dtos.length});
  }

  Future<bool> hasAny() async => _store.box<SubjectDto>().count() > 0;
}

