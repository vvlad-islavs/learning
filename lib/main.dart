import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';

import 'package:learning/core/core.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final logger = AppLogger();

  FlutterError.onError = (details) {
    FlutterError.presentError(details);
    logger.error(
      'flutter_error',
      details.exception,
      details.stack,
      {'context': details.context?.toDescription()},
    );
  };

  PlatformDispatcher.instance.onError = (error, stack) {
    logger.error('platform_error', error, stack);
    return true;
  };

  runZonedGuarded(
    () => runApp(const AppBootstrap()),
    (error, stack) => logger.error('zone_error', error, stack),
  );
}
