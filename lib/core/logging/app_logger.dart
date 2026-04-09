import 'package:flutter/foundation.dart';

class AppLogger {
  void debug(String event, [Map<String, Object?> data = const {}]) {
    _log('debug', event, data);
  }

  void info(String event, [Map<String, Object?> data = const {}]) {
    _log('info', event, data);
  }

  void warn(String event, [Map<String, Object?> data = const {}]) {
    _log('warn', event, data);
  }

  void error(String event, Object error, [StackTrace? st, Map<String, Object?> data = const {}]) {
    _log('error', event, <String, Object?>{'error': error.toString(), ...data});
    if (st != null) {
      debugPrint(st.toString());
    }
  }

  void _log(String level, String event, Map<String, Object?> data) {
    final payload = data.isEmpty ? '' : ' ${data.toString()}';
    debugPrint('[$level] $event$payload');
  }
}

