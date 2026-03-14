// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'world_scan_provider.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_World _$WorldFromJson(Map<String, dynamic> json) => _World(
  id: json['id'] as String,
  name: json['name'] as String,
  visitedAt: DateTime.parse(json['visitedAt'] as String),
);

Map<String, dynamic> _$WorldToJson(_World instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'visitedAt': instance.visitedAt.toIso8601String(),
};

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// ウィジェットテストで DI できるようにファイルシステムをプロバイダーで提供する

@ProviderFor(fileSystem)
final fileSystemProvider = FileSystemProvider._();

/// ウィジェットテストで DI できるようにファイルシステムをプロバイダーで提供する

final class FileSystemProvider
    extends $FunctionalProvider<FileSystem, FileSystem, FileSystem>
    with $Provider<FileSystem> {
  /// ウィジェットテストで DI できるようにファイルシステムをプロバイダーで提供する
  FileSystemProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'fileSystemProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$fileSystemHash();

  @$internal
  @override
  $ProviderElement<FileSystem> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  FileSystem create(Ref ref) {
    return fileSystem(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FileSystem value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FileSystem>(value),
    );
  }
}

String _$fileSystemHash() => r'a9bb09c543d2511a50bd4b8c2e342037eb4cc31f';

/// VRChat 写真ディレクトリをスキャンしてワールド一覧を返す。
/// 日付ディレクトリ単位で中間結果を yield し、UI に逐次反映する。
/// 同じワールドの複数写真は最新の visitedAt だけ保持し、降順でソートして返す。

@ProviderFor(worldScan)
final worldScanProvider = WorldScanProvider._();

/// VRChat 写真ディレクトリをスキャンしてワールド一覧を返す。
/// 日付ディレクトリ単位で中間結果を yield し、UI に逐次反映する。
/// 同じワールドの複数写真は最新の visitedAt だけ保持し、降順でソートして返す。

final class WorldScanProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<World>>,
          List<World>,
          Stream<List<World>>
        >
    with $FutureModifier<List<World>>, $StreamProvider<List<World>> {
  /// VRChat 写真ディレクトリをスキャンしてワールド一覧を返す。
  /// 日付ディレクトリ単位で中間結果を yield し、UI に逐次反映する。
  /// 同じワールドの複数写真は最新の visitedAt だけ保持し、降順でソートして返す。
  WorldScanProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'worldScanProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$worldScanHash();

  @$internal
  @override
  $StreamProviderElement<List<World>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<World>> create(Ref ref) {
    return worldScan(ref);
  }
}

String _$worldScanHash() => r'ad7c39b8405aef55313ae64fac878ea64728e199';
