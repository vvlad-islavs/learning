import 'package:flutter/material.dart';
import 'package:learning/core/core.dart';
import 'package:learning/features/features.dart';
import 'package:provider/provider.dart';

class AppBootstrap extends StatelessWidget {
  const AppBootstrap({super.key});

  @override
  Widget build(BuildContext context) {
    return const AppScope(child: _AppRoot());
  }
}

class _AppRoot extends StatelessWidget {
  const _AppRoot();

  @override
  Widget build(BuildContext context) {
    final settingsVm = context.watch<SettingsVm>();
    final router = getIt<AppRouter>();
    final logger = getIt<AppLogger>();

    return MaterialApp.router(
      title: 'Learning',
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      debugShowCheckedModeBanner: false,
      themeMode: settingsVm.themeMode,
      routerConfig: router.config(
        navigatorObservers: () => [AppRouterObserver(logger)],
      ),
    );
  }
}

