// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'scan_settings_notifier.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ScanSettings _$ScanSettingsFromJson(Map<String, dynamic> json) =>
    _ScanSettings(scanPath: json['scanPath'] as String?);

Map<String, dynamic> _$ScanSettingsToJson(_ScanSettings instance) =>
    <String, dynamic>{'scanPath': instance.scanPath};

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// スキャン設定を管理する Notifier。設定は SQLite に永続化される。

@ProviderFor(ScanSettingsNotifier)
final scanSettingsProvider = ScanSettingsNotifierProvider._();

/// スキャン設定を管理する Notifier。設定は SQLite に永続化される。
final class ScanSettingsNotifierProvider
    extends $AsyncNotifierProvider<ScanSettingsNotifier, ScanSettings> {
  /// スキャン設定を管理する Notifier。設定は SQLite に永続化される。
  ScanSettingsNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'scanSettingsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$scanSettingsNotifierHash();

  @$internal
  @override
  ScanSettingsNotifier create() => ScanSettingsNotifier();
}

String _$scanSettingsNotifierHash() =>
    r'9af87f02af929a9010486422e618b43c749a426a';

/// スキャン設定を管理する Notifier。設定は SQLite に永続化される。

abstract class _$ScanSettingsNotifier extends $AsyncNotifier<ScanSettings> {
  FutureOr<ScanSettings> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<ScanSettings>, ScanSettings>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<ScanSettings>, ScanSettings>,
              AsyncValue<ScanSettings>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
