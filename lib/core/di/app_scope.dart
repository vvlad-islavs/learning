import 'package:flutter/material.dart';
import 'package:learning/core/core.dart';
import 'package:learning/features/features.dart';
import 'package:provider/provider.dart';

class AppScope extends StatefulWidget {
  const AppScope({super.key, required this.child});

  final Widget child;

  @override
  State<AppScope> createState() => _AppScopeState();
}

class _AppScopeState extends State<AppScope> {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: GetItContainer.init(),
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const MaterialApp(home: Scaffold(body: Center(child: CircularProgressIndicator())));
        }
        if (snapshot.hasError) {
          return MaterialApp(
            home: Scaffold(
              body: Center(child: Text('Init error: ${snapshot.error}')),
            ),
          );
        }

        return MultiProvider(
          providers: [
            ChangeNotifierProvider(create: (_) => getIt<SettingsVm>()..load()),
          ],
          child: widget.child,
        );
      },
    );
  }

  @override
  void dispose() {
    GetItContainer.dispose();
    super.dispose();
  }
}

