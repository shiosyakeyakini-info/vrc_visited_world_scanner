import 'dart:io';

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:vrc_visited_world_scanner/app_logger.dart';
import 'package:vrc_visited_world_scanner/router/app_router.dart';

final _appRouter = AppRouter();

void main() {
  initLogging();

  // Windows / Linux では sqflite_common_ffi で SQLite を初期化する
  if (Platform.isWindows || Platform.isLinux) {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  }
  runApp(
    ProviderScope(
      observers: [ProviderLogger()],
      child: const MyApp(),
    ),
  );
}

/// アプリのルートウィジェット
class MyApp extends StatelessWidget {
  /// アプリのルートウィジェット
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'VRC Visited World Scanner',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      routerConfig: _appRouter.config(),
    );
  }
}
