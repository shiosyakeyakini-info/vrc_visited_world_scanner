import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hooks_riverpod/experimental/persist.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vrc_visited_world_scanner/providers/dio_provider.dart';
import 'package:vrc_visited_world_scanner/providers/storage_provider.dart';

part 'world_cache_notifier.freezed.dart';
part 'world_cache_notifier.g.dart';

/// `"none"` など無効な日付文字列を null に変換するコンバーター。
DateTime? _parseDateOrNull(dynamic value) {
  if (value is! String || value.isEmpty) return null;
  return DateTime.tryParse(value);
}

/// VRChat API `/worlds/{id}` のレスポンスモデル
@freezed
abstract class VrcWorldDetail with _$VrcWorldDetail {
  /// VRChat API レスポンスを生成する
  const factory VrcWorldDetail({
    required String id,
    required String name,
    String? description,
    String? thumbnailImageUrl,
    String? imageUrl,
    String? authorId,
    String? authorName,
    String? organization,
    String? releaseStatus,
    int? capacity,
    int? recommendedCapacity,
    int? occupants,
    int? publicOccupants,
    int? privateOccupants,
    int? favorites,
    int? visits,
    int? popularity,
    int? heat,
    int? version,
    bool? featured,
    @JsonKey(name: 'created_at', fromJson: _parseDateOrNull)
    DateTime? createdAt,
    @JsonKey(name: 'updated_at', fromJson: _parseDateOrNull)
    DateTime? updatedAt,
    @JsonKey(fromJson: _parseDateOrNull) DateTime? publicationDate,
    @JsonKey(fromJson: _parseDateOrNull) DateTime? labsPublicationDate,
    @Default([]) List<String> tags,
    @Default([]) List<String> udonProducts,
  }) = _VrcWorldDetail;

  /// JSON からデシリアライズする
  factory VrcWorldDetail.fromJson(Map<String, dynamic> json) =>
      _$VrcWorldDetailFromJson(json);
}

/// VRChat API から取得したワールド詳細をキャッシュ・永続化する Notifier。
/// キー: worldId, 値: VrcWorldDetail
@riverpod
class WorldCacheNotifier extends _$WorldCacheNotifier {
  /// 現在フェッチ中のワールドIDセット（重複リクエスト防止）
  final Set<String> _inflight = {};

  @override
  Future<Map<String, VrcWorldDetail>> build() async {
    await persist(
      ref.watch(storageProvider.future),
      key: 'world_cache',
      options: const StorageOptions(
        cacheTime: StorageCacheTime.unsafe_forever,
      ),
      encode: (cache) =>
          jsonEncode(cache.map((k, v) => MapEntry(k, v.toJson()))),
      decode: (json) =>
          (jsonDecode(json) as Map<String, dynamic>).map(
            (k, v) => MapEntry(
              k,
              VrcWorldDetail.fromJson(v as Map<String, dynamic>),
            ),
          ),
    ).future;

    if (state.hasValue) return state.requireValue;
    return {};
  }

  /// ワールドを VRChat API から取得してキャッシュを更新する。
  /// 既に取得済み・フェッチ中の場合はスキップする。リクエスト前に短いディレイを挟む。
  Future<void> fetchAndCache(String worldId) async {
    final cache = await future;
    if (cache.containsKey(worldId)) return;
    if (_inflight.contains(worldId)) return;
    _inflight.add(worldId);

    try {
      final response = await ref.read(dioProvider).get<Map<String, dynamic>>(
        '/worlds/$worldId',
      );
      final data = response.data;
      if (data != null) {
        final detail = VrcWorldDetail.fromJson(data);
        state = AsyncData({...(await future), worldId: detail});
      }
    } on DioException {
      // ネットワークエラーは無視してキャッシュなしで続行
    } finally {
      _inflight.remove(worldId);
    }
  }

  /// キャッシュを全消去する
  Future<void> clearCache() async {
    state = const AsyncData(<String, VrcWorldDetail>{});
  }
}
