// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'world_cache_notifier.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VrcWorldDetail {

 String get id; String get name; String? get description; String? get thumbnailImageUrl; String? get imageUrl; String? get authorId; String? get authorName; String? get organization; String? get releaseStatus; int? get capacity; int? get recommendedCapacity; int? get occupants; int? get publicOccupants; int? get privateOccupants; int? get favorites; int? get visits; int? get popularity; int? get heat; int? get version; bool? get featured;@JsonKey(name: 'created_at', fromJson: _parseDateOrNull) DateTime? get createdAt;@JsonKey(name: 'updated_at', fromJson: _parseDateOrNull) DateTime? get updatedAt;@JsonKey(fromJson: _parseDateOrNull) DateTime? get publicationDate;@JsonKey(fromJson: _parseDateOrNull) DateTime? get labsPublicationDate; List<String> get tags; List<String> get udonProducts;
/// Create a copy of VrcWorldDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VrcWorldDetailCopyWith<VrcWorldDetail> get copyWith => _$VrcWorldDetailCopyWithImpl<VrcWorldDetail>(this as VrcWorldDetail, _$identity);

  /// Serializes this VrcWorldDetail to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VrcWorldDetail&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.thumbnailImageUrl, thumbnailImageUrl) || other.thumbnailImageUrl == thumbnailImageUrl)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.authorId, authorId) || other.authorId == authorId)&&(identical(other.authorName, authorName) || other.authorName == authorName)&&(identical(other.organization, organization) || other.organization == organization)&&(identical(other.releaseStatus, releaseStatus) || other.releaseStatus == releaseStatus)&&(identical(other.capacity, capacity) || other.capacity == capacity)&&(identical(other.recommendedCapacity, recommendedCapacity) || other.recommendedCapacity == recommendedCapacity)&&(identical(other.occupants, occupants) || other.occupants == occupants)&&(identical(other.publicOccupants, publicOccupants) || other.publicOccupants == publicOccupants)&&(identical(other.privateOccupants, privateOccupants) || other.privateOccupants == privateOccupants)&&(identical(other.favorites, favorites) || other.favorites == favorites)&&(identical(other.visits, visits) || other.visits == visits)&&(identical(other.popularity, popularity) || other.popularity == popularity)&&(identical(other.heat, heat) || other.heat == heat)&&(identical(other.version, version) || other.version == version)&&(identical(other.featured, featured) || other.featured == featured)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.publicationDate, publicationDate) || other.publicationDate == publicationDate)&&(identical(other.labsPublicationDate, labsPublicationDate) || other.labsPublicationDate == labsPublicationDate)&&const DeepCollectionEquality().equals(other.tags, tags)&&const DeepCollectionEquality().equals(other.udonProducts, udonProducts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,name,description,thumbnailImageUrl,imageUrl,authorId,authorName,organization,releaseStatus,capacity,recommendedCapacity,occupants,publicOccupants,privateOccupants,favorites,visits,popularity,heat,version,featured,createdAt,updatedAt,publicationDate,labsPublicationDate,const DeepCollectionEquality().hash(tags),const DeepCollectionEquality().hash(udonProducts)]);

@override
String toString() {
  return 'VrcWorldDetail(id: $id, name: $name, description: $description, thumbnailImageUrl: $thumbnailImageUrl, imageUrl: $imageUrl, authorId: $authorId, authorName: $authorName, organization: $organization, releaseStatus: $releaseStatus, capacity: $capacity, recommendedCapacity: $recommendedCapacity, occupants: $occupants, publicOccupants: $publicOccupants, privateOccupants: $privateOccupants, favorites: $favorites, visits: $visits, popularity: $popularity, heat: $heat, version: $version, featured: $featured, createdAt: $createdAt, updatedAt: $updatedAt, publicationDate: $publicationDate, labsPublicationDate: $labsPublicationDate, tags: $tags, udonProducts: $udonProducts)';
}


}

/// @nodoc
abstract mixin class $VrcWorldDetailCopyWith<$Res>  {
  factory $VrcWorldDetailCopyWith(VrcWorldDetail value, $Res Function(VrcWorldDetail) _then) = _$VrcWorldDetailCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? description, String? thumbnailImageUrl, String? imageUrl, String? authorId, String? authorName, String? organization, String? releaseStatus, int? capacity, int? recommendedCapacity, int? occupants, int? publicOccupants, int? privateOccupants, int? favorites, int? visits, int? popularity, int? heat, int? version, bool? featured,@JsonKey(name: 'created_at', fromJson: _parseDateOrNull) DateTime? createdAt,@JsonKey(name: 'updated_at', fromJson: _parseDateOrNull) DateTime? updatedAt,@JsonKey(fromJson: _parseDateOrNull) DateTime? publicationDate,@JsonKey(fromJson: _parseDateOrNull) DateTime? labsPublicationDate, List<String> tags, List<String> udonProducts
});




}
/// @nodoc
class _$VrcWorldDetailCopyWithImpl<$Res>
    implements $VrcWorldDetailCopyWith<$Res> {
  _$VrcWorldDetailCopyWithImpl(this._self, this._then);

  final VrcWorldDetail _self;
  final $Res Function(VrcWorldDetail) _then;

/// Create a copy of VrcWorldDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? thumbnailImageUrl = freezed,Object? imageUrl = freezed,Object? authorId = freezed,Object? authorName = freezed,Object? organization = freezed,Object? releaseStatus = freezed,Object? capacity = freezed,Object? recommendedCapacity = freezed,Object? occupants = freezed,Object? publicOccupants = freezed,Object? privateOccupants = freezed,Object? favorites = freezed,Object? visits = freezed,Object? popularity = freezed,Object? heat = freezed,Object? version = freezed,Object? featured = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,Object? publicationDate = freezed,Object? labsPublicationDate = freezed,Object? tags = null,Object? udonProducts = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,thumbnailImageUrl: freezed == thumbnailImageUrl ? _self.thumbnailImageUrl : thumbnailImageUrl // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,authorId: freezed == authorId ? _self.authorId : authorId // ignore: cast_nullable_to_non_nullable
as String?,authorName: freezed == authorName ? _self.authorName : authorName // ignore: cast_nullable_to_non_nullable
as String?,organization: freezed == organization ? _self.organization : organization // ignore: cast_nullable_to_non_nullable
as String?,releaseStatus: freezed == releaseStatus ? _self.releaseStatus : releaseStatus // ignore: cast_nullable_to_non_nullable
as String?,capacity: freezed == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as int?,recommendedCapacity: freezed == recommendedCapacity ? _self.recommendedCapacity : recommendedCapacity // ignore: cast_nullable_to_non_nullable
as int?,occupants: freezed == occupants ? _self.occupants : occupants // ignore: cast_nullable_to_non_nullable
as int?,publicOccupants: freezed == publicOccupants ? _self.publicOccupants : publicOccupants // ignore: cast_nullable_to_non_nullable
as int?,privateOccupants: freezed == privateOccupants ? _self.privateOccupants : privateOccupants // ignore: cast_nullable_to_non_nullable
as int?,favorites: freezed == favorites ? _self.favorites : favorites // ignore: cast_nullable_to_non_nullable
as int?,visits: freezed == visits ? _self.visits : visits // ignore: cast_nullable_to_non_nullable
as int?,popularity: freezed == popularity ? _self.popularity : popularity // ignore: cast_nullable_to_non_nullable
as int?,heat: freezed == heat ? _self.heat : heat // ignore: cast_nullable_to_non_nullable
as int?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,featured: freezed == featured ? _self.featured : featured // ignore: cast_nullable_to_non_nullable
as bool?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,publicationDate: freezed == publicationDate ? _self.publicationDate : publicationDate // ignore: cast_nullable_to_non_nullable
as DateTime?,labsPublicationDate: freezed == labsPublicationDate ? _self.labsPublicationDate : labsPublicationDate // ignore: cast_nullable_to_non_nullable
as DateTime?,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,udonProducts: null == udonProducts ? _self.udonProducts : udonProducts // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [VrcWorldDetail].
extension VrcWorldDetailPatterns on VrcWorldDetail {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VrcWorldDetail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VrcWorldDetail() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VrcWorldDetail value)  $default,){
final _that = this;
switch (_that) {
case _VrcWorldDetail():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VrcWorldDetail value)?  $default,){
final _that = this;
switch (_that) {
case _VrcWorldDetail() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? description,  String? thumbnailImageUrl,  String? imageUrl,  String? authorId,  String? authorName,  String? organization,  String? releaseStatus,  int? capacity,  int? recommendedCapacity,  int? occupants,  int? publicOccupants,  int? privateOccupants,  int? favorites,  int? visits,  int? popularity,  int? heat,  int? version,  bool? featured, @JsonKey(name: 'created_at', fromJson: _parseDateOrNull)  DateTime? createdAt, @JsonKey(name: 'updated_at', fromJson: _parseDateOrNull)  DateTime? updatedAt, @JsonKey(fromJson: _parseDateOrNull)  DateTime? publicationDate, @JsonKey(fromJson: _parseDateOrNull)  DateTime? labsPublicationDate,  List<String> tags,  List<String> udonProducts)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VrcWorldDetail() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.thumbnailImageUrl,_that.imageUrl,_that.authorId,_that.authorName,_that.organization,_that.releaseStatus,_that.capacity,_that.recommendedCapacity,_that.occupants,_that.publicOccupants,_that.privateOccupants,_that.favorites,_that.visits,_that.popularity,_that.heat,_that.version,_that.featured,_that.createdAt,_that.updatedAt,_that.publicationDate,_that.labsPublicationDate,_that.tags,_that.udonProducts);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? description,  String? thumbnailImageUrl,  String? imageUrl,  String? authorId,  String? authorName,  String? organization,  String? releaseStatus,  int? capacity,  int? recommendedCapacity,  int? occupants,  int? publicOccupants,  int? privateOccupants,  int? favorites,  int? visits,  int? popularity,  int? heat,  int? version,  bool? featured, @JsonKey(name: 'created_at', fromJson: _parseDateOrNull)  DateTime? createdAt, @JsonKey(name: 'updated_at', fromJson: _parseDateOrNull)  DateTime? updatedAt, @JsonKey(fromJson: _parseDateOrNull)  DateTime? publicationDate, @JsonKey(fromJson: _parseDateOrNull)  DateTime? labsPublicationDate,  List<String> tags,  List<String> udonProducts)  $default,) {final _that = this;
switch (_that) {
case _VrcWorldDetail():
return $default(_that.id,_that.name,_that.description,_that.thumbnailImageUrl,_that.imageUrl,_that.authorId,_that.authorName,_that.organization,_that.releaseStatus,_that.capacity,_that.recommendedCapacity,_that.occupants,_that.publicOccupants,_that.privateOccupants,_that.favorites,_that.visits,_that.popularity,_that.heat,_that.version,_that.featured,_that.createdAt,_that.updatedAt,_that.publicationDate,_that.labsPublicationDate,_that.tags,_that.udonProducts);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? description,  String? thumbnailImageUrl,  String? imageUrl,  String? authorId,  String? authorName,  String? organization,  String? releaseStatus,  int? capacity,  int? recommendedCapacity,  int? occupants,  int? publicOccupants,  int? privateOccupants,  int? favorites,  int? visits,  int? popularity,  int? heat,  int? version,  bool? featured, @JsonKey(name: 'created_at', fromJson: _parseDateOrNull)  DateTime? createdAt, @JsonKey(name: 'updated_at', fromJson: _parseDateOrNull)  DateTime? updatedAt, @JsonKey(fromJson: _parseDateOrNull)  DateTime? publicationDate, @JsonKey(fromJson: _parseDateOrNull)  DateTime? labsPublicationDate,  List<String> tags,  List<String> udonProducts)?  $default,) {final _that = this;
switch (_that) {
case _VrcWorldDetail() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.thumbnailImageUrl,_that.imageUrl,_that.authorId,_that.authorName,_that.organization,_that.releaseStatus,_that.capacity,_that.recommendedCapacity,_that.occupants,_that.publicOccupants,_that.privateOccupants,_that.favorites,_that.visits,_that.popularity,_that.heat,_that.version,_that.featured,_that.createdAt,_that.updatedAt,_that.publicationDate,_that.labsPublicationDate,_that.tags,_that.udonProducts);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VrcWorldDetail implements VrcWorldDetail {
  const _VrcWorldDetail({required this.id, required this.name, this.description, this.thumbnailImageUrl, this.imageUrl, this.authorId, this.authorName, this.organization, this.releaseStatus, this.capacity, this.recommendedCapacity, this.occupants, this.publicOccupants, this.privateOccupants, this.favorites, this.visits, this.popularity, this.heat, this.version, this.featured, @JsonKey(name: 'created_at', fromJson: _parseDateOrNull) this.createdAt, @JsonKey(name: 'updated_at', fromJson: _parseDateOrNull) this.updatedAt, @JsonKey(fromJson: _parseDateOrNull) this.publicationDate, @JsonKey(fromJson: _parseDateOrNull) this.labsPublicationDate, final  List<String> tags = const [], final  List<String> udonProducts = const []}): _tags = tags,_udonProducts = udonProducts;
  factory _VrcWorldDetail.fromJson(Map<String, dynamic> json) => _$VrcWorldDetailFromJson(json);

@override final  String id;
@override final  String name;
@override final  String? description;
@override final  String? thumbnailImageUrl;
@override final  String? imageUrl;
@override final  String? authorId;
@override final  String? authorName;
@override final  String? organization;
@override final  String? releaseStatus;
@override final  int? capacity;
@override final  int? recommendedCapacity;
@override final  int? occupants;
@override final  int? publicOccupants;
@override final  int? privateOccupants;
@override final  int? favorites;
@override final  int? visits;
@override final  int? popularity;
@override final  int? heat;
@override final  int? version;
@override final  bool? featured;
@override@JsonKey(name: 'created_at', fromJson: _parseDateOrNull) final  DateTime? createdAt;
@override@JsonKey(name: 'updated_at', fromJson: _parseDateOrNull) final  DateTime? updatedAt;
@override@JsonKey(fromJson: _parseDateOrNull) final  DateTime? publicationDate;
@override@JsonKey(fromJson: _parseDateOrNull) final  DateTime? labsPublicationDate;
 final  List<String> _tags;
@override@JsonKey() List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

 final  List<String> _udonProducts;
@override@JsonKey() List<String> get udonProducts {
  if (_udonProducts is EqualUnmodifiableListView) return _udonProducts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_udonProducts);
}


/// Create a copy of VrcWorldDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VrcWorldDetailCopyWith<_VrcWorldDetail> get copyWith => __$VrcWorldDetailCopyWithImpl<_VrcWorldDetail>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VrcWorldDetailToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VrcWorldDetail&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.thumbnailImageUrl, thumbnailImageUrl) || other.thumbnailImageUrl == thumbnailImageUrl)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.authorId, authorId) || other.authorId == authorId)&&(identical(other.authorName, authorName) || other.authorName == authorName)&&(identical(other.organization, organization) || other.organization == organization)&&(identical(other.releaseStatus, releaseStatus) || other.releaseStatus == releaseStatus)&&(identical(other.capacity, capacity) || other.capacity == capacity)&&(identical(other.recommendedCapacity, recommendedCapacity) || other.recommendedCapacity == recommendedCapacity)&&(identical(other.occupants, occupants) || other.occupants == occupants)&&(identical(other.publicOccupants, publicOccupants) || other.publicOccupants == publicOccupants)&&(identical(other.privateOccupants, privateOccupants) || other.privateOccupants == privateOccupants)&&(identical(other.favorites, favorites) || other.favorites == favorites)&&(identical(other.visits, visits) || other.visits == visits)&&(identical(other.popularity, popularity) || other.popularity == popularity)&&(identical(other.heat, heat) || other.heat == heat)&&(identical(other.version, version) || other.version == version)&&(identical(other.featured, featured) || other.featured == featured)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.publicationDate, publicationDate) || other.publicationDate == publicationDate)&&(identical(other.labsPublicationDate, labsPublicationDate) || other.labsPublicationDate == labsPublicationDate)&&const DeepCollectionEquality().equals(other._tags, _tags)&&const DeepCollectionEquality().equals(other._udonProducts, _udonProducts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,name,description,thumbnailImageUrl,imageUrl,authorId,authorName,organization,releaseStatus,capacity,recommendedCapacity,occupants,publicOccupants,privateOccupants,favorites,visits,popularity,heat,version,featured,createdAt,updatedAt,publicationDate,labsPublicationDate,const DeepCollectionEquality().hash(_tags),const DeepCollectionEquality().hash(_udonProducts)]);

@override
String toString() {
  return 'VrcWorldDetail(id: $id, name: $name, description: $description, thumbnailImageUrl: $thumbnailImageUrl, imageUrl: $imageUrl, authorId: $authorId, authorName: $authorName, organization: $organization, releaseStatus: $releaseStatus, capacity: $capacity, recommendedCapacity: $recommendedCapacity, occupants: $occupants, publicOccupants: $publicOccupants, privateOccupants: $privateOccupants, favorites: $favorites, visits: $visits, popularity: $popularity, heat: $heat, version: $version, featured: $featured, createdAt: $createdAt, updatedAt: $updatedAt, publicationDate: $publicationDate, labsPublicationDate: $labsPublicationDate, tags: $tags, udonProducts: $udonProducts)';
}


}

/// @nodoc
abstract mixin class _$VrcWorldDetailCopyWith<$Res> implements $VrcWorldDetailCopyWith<$Res> {
  factory _$VrcWorldDetailCopyWith(_VrcWorldDetail value, $Res Function(_VrcWorldDetail) _then) = __$VrcWorldDetailCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? description, String? thumbnailImageUrl, String? imageUrl, String? authorId, String? authorName, String? organization, String? releaseStatus, int? capacity, int? recommendedCapacity, int? occupants, int? publicOccupants, int? privateOccupants, int? favorites, int? visits, int? popularity, int? heat, int? version, bool? featured,@JsonKey(name: 'created_at', fromJson: _parseDateOrNull) DateTime? createdAt,@JsonKey(name: 'updated_at', fromJson: _parseDateOrNull) DateTime? updatedAt,@JsonKey(fromJson: _parseDateOrNull) DateTime? publicationDate,@JsonKey(fromJson: _parseDateOrNull) DateTime? labsPublicationDate, List<String> tags, List<String> udonProducts
});




}
/// @nodoc
class __$VrcWorldDetailCopyWithImpl<$Res>
    implements _$VrcWorldDetailCopyWith<$Res> {
  __$VrcWorldDetailCopyWithImpl(this._self, this._then);

  final _VrcWorldDetail _self;
  final $Res Function(_VrcWorldDetail) _then;

/// Create a copy of VrcWorldDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? thumbnailImageUrl = freezed,Object? imageUrl = freezed,Object? authorId = freezed,Object? authorName = freezed,Object? organization = freezed,Object? releaseStatus = freezed,Object? capacity = freezed,Object? recommendedCapacity = freezed,Object? occupants = freezed,Object? publicOccupants = freezed,Object? privateOccupants = freezed,Object? favorites = freezed,Object? visits = freezed,Object? popularity = freezed,Object? heat = freezed,Object? version = freezed,Object? featured = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,Object? publicationDate = freezed,Object? labsPublicationDate = freezed,Object? tags = null,Object? udonProducts = null,}) {
  return _then(_VrcWorldDetail(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,thumbnailImageUrl: freezed == thumbnailImageUrl ? _self.thumbnailImageUrl : thumbnailImageUrl // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,authorId: freezed == authorId ? _self.authorId : authorId // ignore: cast_nullable_to_non_nullable
as String?,authorName: freezed == authorName ? _self.authorName : authorName // ignore: cast_nullable_to_non_nullable
as String?,organization: freezed == organization ? _self.organization : organization // ignore: cast_nullable_to_non_nullable
as String?,releaseStatus: freezed == releaseStatus ? _self.releaseStatus : releaseStatus // ignore: cast_nullable_to_non_nullable
as String?,capacity: freezed == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as int?,recommendedCapacity: freezed == recommendedCapacity ? _self.recommendedCapacity : recommendedCapacity // ignore: cast_nullable_to_non_nullable
as int?,occupants: freezed == occupants ? _self.occupants : occupants // ignore: cast_nullable_to_non_nullable
as int?,publicOccupants: freezed == publicOccupants ? _self.publicOccupants : publicOccupants // ignore: cast_nullable_to_non_nullable
as int?,privateOccupants: freezed == privateOccupants ? _self.privateOccupants : privateOccupants // ignore: cast_nullable_to_non_nullable
as int?,favorites: freezed == favorites ? _self.favorites : favorites // ignore: cast_nullable_to_non_nullable
as int?,visits: freezed == visits ? _self.visits : visits // ignore: cast_nullable_to_non_nullable
as int?,popularity: freezed == popularity ? _self.popularity : popularity // ignore: cast_nullable_to_non_nullable
as int?,heat: freezed == heat ? _self.heat : heat // ignore: cast_nullable_to_non_nullable
as int?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,featured: freezed == featured ? _self.featured : featured // ignore: cast_nullable_to_non_nullable
as bool?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,publicationDate: freezed == publicationDate ? _self.publicationDate : publicationDate // ignore: cast_nullable_to_non_nullable
as DateTime?,labsPublicationDate: freezed == labsPublicationDate ? _self.labsPublicationDate : labsPublicationDate // ignore: cast_nullable_to_non_nullable
as DateTime?,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,udonProducts: null == udonProducts ? _self._udonProducts : udonProducts // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
