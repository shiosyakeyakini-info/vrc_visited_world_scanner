import 'package:flutter/foundation.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:logging/logging.dart';

export 'package:logging/logging.dart' show Logger;

/// アプリ全体で使うロガーを取得する。
/// 名前でモジュールを区別できる。
///
/// 例: `final _log = appLogger('WorldScanProvider');`
Logger appLogger(String name) => Logger(name);

/// ロギングシステムを初期化する。
/// `main()` の先頭で呼ぶ。
void initLogging() {
  Logger.root.level = kDebugMode ? Level.ALL : Level.WARNING;
  Logger.root.onRecord.listen((record) {
    // HH:mm:ss.mmm
    final time = record.time.toIso8601String().substring(11, 23);
    final prefix =
        '[$time] ${record.level.name.padRight(7)} ${record.loggerName}';

    if (record.level >= Level.SEVERE) {
      debugPrint('$prefix\n${record.message}');
      if (record.error != null) debugPrint('  error: ${record.error}');
      if (record.stackTrace != null) debugPrint('${record.stackTrace}');
    } else {
      debugPrint('$prefix: ${record.message}');
    }
  });
}

/// Riverpod プロバイダーのライフサイクルをログに記録するオブザーバー。
final class ProviderLogger extends ProviderObserver {
  final Logger _log = appLogger('Riverpod');

  String _name(ProviderObserverContext context) =>
      context.provider.name ?? context.provider.runtimeType.toString();

  @override
  void didAddProvider(ProviderObserverContext context, Object? value) {
    _log.fine('created  ${_name(context)}');
  }

  @override
  void didDisposeProvider(ProviderObserverContext context) {
    _log.fine('disposed ${_name(context)}');
  }

  @override
  void didUpdateProvider(
    ProviderObserverContext context,
    Object? previousValue,
    Object? newValue,
  ) {
    _log.fine('updated  ${_name(context)}');
  }

  @override
  void providerDidFail(
    ProviderObserverContext context,
    Object error,
    StackTrace stackTrace,
  ) {
    _log.severe('failed   ${_name(context)}', error, stackTrace);
  }
}
