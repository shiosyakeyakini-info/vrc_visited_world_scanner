// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'world_cache_notifier.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VrcWorldDetail _$VrcWorldDetailFromJson(Map<String, dynamic> json) =>
    _VrcWorldDetail(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String?,
      thumbnailImageUrl: json['thumbnailImageUrl'] as String?,
      imageUrl: json['imageUrl'] as String?,
      authorId: json['authorId'] as String?,
      authorName: json['authorName'] as String?,
      organization: json['organization'] as String?,
      releaseStatus: json['releaseStatus'] as String?,
      capacity: (json['capacity'] as num?)?.toInt(),
      recommendedCapacity: (json['recommendedCapacity'] as num?)?.toInt(),
      occupants: (json['occupants'] as num?)?.toInt(),
      publicOccupants: (json['publicOccupants'] as num?)?.toInt(),
      privateOccupants: (json['privateOccupants'] as num?)?.toInt(),
      favorites: (json['favorites'] as num?)?.toInt(),
      visits: (json['visits'] as num?)?.toInt(),
      popularity: (json['popularity'] as num?)?.toInt(),
      heat: (json['heat'] as num?)?.toInt(),
      version: (json['version'] as num?)?.toInt(),
      featured: json['featured'] as bool?,
      createdAt: _parseDateOrNull(json['created_at']),
      updatedAt: _parseDateOrNull(json['updated_at']),
      publicationDate: _parseDateOrNull(json['publicationDate']),
      labsPublicationDate: _parseDateOrNull(json['labsPublicationDate']),
      tags:
          (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
          const [],
      udonProducts:
          (json['udonProducts'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$VrcWorldDetailToJson(_VrcWorldDetail instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'thumbnailImageUrl': instance.thumbnailImageUrl,
      'imageUrl': instance.imageUrl,
      'authorId': instance.authorId,
      'authorName': instance.authorName,
      'organization': instance.organization,
      'releaseStatus': instance.releaseStatus,
      'capacity': instance.capacity,
      'recommendedCapacity': instance.recommendedCapacity,
      'occupants': instance.occupants,
      'publicOccupants': instance.publicOccupants,
      'privateOccupants': instance.privateOccupants,
      'favorites': instance.favorites,
      'visits': instance.visits,
      'popularity': instance.popularity,
      'heat': instance.heat,
      'version': instance.version,
      'featured': instance.featured,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
      'publicationDate': instance.publicationDate?.toIso8601String(),
      'labsPublicationDate': instance.labsPublicationDate?.toIso8601String(),
      'tags': instance.tags,
      'udonProducts': instance.udonProducts,
    };

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// VRChat API から取得したワールド詳細をキャッシュ・永続化する Notifier。
/// キー: worldId, 値: VrcWorldDetail

@ProviderFor(WorldCacheNotifier)
final worldCacheProvider = WorldCacheNotifierProvider._();

/// VRChat API から取得したワールド詳細をキャッシュ・永続化する Notifier。
/// キー: worldId, 値: VrcWorldDetail
final class WorldCacheNotifierProvider
    extends
        $AsyncNotifierProvider<
          WorldCacheNotifier,
          Map<String, VrcWorldDetail>
        > {
  /// VRChat API から取得したワールド詳細をキャッシュ・永続化する Notifier。
  /// キー: worldId, 値: VrcWorldDetail
  WorldCacheNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'worldCacheProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$worldCacheNotifierHash();

  @$internal
  @override
  WorldCacheNotifier create() => WorldCacheNotifier();
}

String _$worldCacheNotifierHash() =>
    r'c849539b2a66ff2a47033408cdc527de018aeb20';

/// VRChat API から取得したワールド詳細をキャッシュ・永続化する Notifier。
/// キー: worldId, 値: VrcWorldDetail

abstract class _$WorldCacheNotifier
    extends $AsyncNotifier<Map<String, VrcWorldDetail>> {
  FutureOr<Map<String, VrcWorldDetail>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<Map<String, VrcWorldDetail>>,
              Map<String, VrcWorldDetail>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<Map<String, VrcWorldDetail>>,
                Map<String, VrcWorldDetail>
              >,
              AsyncValue<Map<String, VrcWorldDetail>>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
