import 'dart:convert';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hooks_riverpod/experimental/persist.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vrc_visited_world_scanner/providers/storage_provider.dart';

part 'scan_settings_notifier.freezed.dart';
part 'scan_settings_notifier.g.dart';

/// スキャン設定
@freezed
abstract class ScanSettings with _$ScanSettings {
  /// スキャン設定
  const factory ScanSettings({
    /// スキャン対象ディレクトリ (null = VRChatデフォルトパス)
    String? scanPath,
  }) = _ScanSettings;

  /// JSON からデシリアライズする
  factory ScanSettings.fromJson(Map<String, dynamic> json) =>
      _$ScanSettingsFromJson(json);
}

/// スキャン設定を管理する Notifier。設定は SQLite に永続化される。
@riverpod
class ScanSettingsNotifier extends _$ScanSettingsNotifier {
  @override
  Future<ScanSettings> build() async {
    await persist(
      ref.watch(storageProvider.future),
      key: 'scan_settings',
      options: const StorageOptions(
        cacheTime: StorageCacheTime.unsafe_forever,
      ),
      encode: (s) => jsonEncode(s.toJson()),
      decode: (json) => ScanSettings.fromJson(
        jsonDecode(json) as Map<String, dynamic>,
      ),
    ).future;

    if (state.hasValue) return state.requireValue;
    return const ScanSettings();
  }

  /// スキャン対象パスを変更する
  Future<void> setScanPath(String? scanPath) async {
    state = AsyncData((await future).copyWith(scanPath: scanPath));
  }
}
