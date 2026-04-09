import 'package:learning/core/core.dart';
import 'package:learning/objectbox.g.dart';

class ObjectBoxStore {
  ObjectBoxStore(this._logger);

  final AppLogger _logger;
  Store? _store;

  Store get store {
    final s = _store;
    if (s == null) {
      throw StateError('ObjectBox store is not initialized');
    }
    return s;
  }

  Future<void> init() async {
    _store = await openStore();
    _logger.info('objectbox_init');
  }

  Box<T> box<T>() => store.box<T>();

  void dispose() {
    _store?.close();
    _logger.info('objectbox_dispose');
  }
}

