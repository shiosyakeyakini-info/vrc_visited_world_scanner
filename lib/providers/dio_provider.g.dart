// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dio_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// アプリ全体で共有する Dio インスタンス。
/// PrettyDioLogger でリクエスト／レスポンスをコンソールに出力する。

@ProviderFor(dio)
final dioProvider = DioProvider._();

/// アプリ全体で共有する Dio インスタンス。
/// PrettyDioLogger でリクエスト／レスポンスをコンソールに出力する。

final class DioProvider extends $FunctionalProvider<Dio, Dio, Dio>
    with $Provider<Dio> {
  /// アプリ全体で共有する Dio インスタンス。
  /// PrettyDioLogger でリクエスト／レスポンスをコンソールに出力する。
  DioProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dioProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dioHash();

  @$internal
  @override
  $ProviderElement<Dio> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Dio create(Ref ref) {
    return dio(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Dio value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Dio>(value),
    );
  }
}

String _$dioHash() => r'6ef7d3a7529c2fd8fce7d942b1c02d23b4d6220e';
