// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'world_scan_provider.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$World implements DiagnosticableTreeMixin {

/// VRChatワールドID (例: wrld_xxxx-xxxx)
 String get id;/// ワールドの表示名
 String get name;/// このワールドを最後に訪れた日時
 DateTime get visitedAt;
/// Create a copy of World
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorldCopyWith<World> get copyWith => _$WorldCopyWithImpl<World>(this as World, _$identity);

  /// Serializes this World to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'World'))
    ..add(DiagnosticsProperty('id', id))..add(DiagnosticsProperty('name', name))..add(DiagnosticsProperty('visitedAt', visitedAt));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is World&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.visitedAt, visitedAt) || other.visitedAt == visitedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,visitedAt);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'World(id: $id, name: $name, visitedAt: $visitedAt)';
}


}

/// @nodoc
abstract mixin class $WorldCopyWith<$Res>  {
  factory $WorldCopyWith(World value, $Res Function(World) _then) = _$WorldCopyWithImpl;
@useResult
$Res call({
 String id, String name, DateTime visitedAt
});




}
/// @nodoc
class _$WorldCopyWithImpl<$Res>
    implements $WorldCopyWith<$Res> {
  _$WorldCopyWithImpl(this._self, this._then);

  final World _self;
  final $Res Function(World) _then;

/// Create a copy of World
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? visitedAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,visitedAt: null == visitedAt ? _self.visitedAt : visitedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [World].
extension WorldPatterns on World {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _World value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _World() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _World value)  $default,){
final _that = this;
switch (_that) {
case _World():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _World value)?  $default,){
final _that = this;
switch (_that) {
case _World() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  DateTime visitedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _World() when $default != null:
return $default(_that.id,_that.name,_that.visitedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  DateTime visitedAt)  $default,) {final _that = this;
switch (_that) {
case _World():
return $default(_that.id,_that.name,_that.visitedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  DateTime visitedAt)?  $default,) {final _that = this;
switch (_that) {
case _World() when $default != null:
return $default(_that.id,_that.name,_that.visitedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _World with DiagnosticableTreeMixin implements World {
  const _World({required this.id, required this.name, required this.visitedAt});
  factory _World.fromJson(Map<String, dynamic> json) => _$WorldFromJson(json);

/// VRChatワールドID (例: wrld_xxxx-xxxx)
@override final  String id;
/// ワールドの表示名
@override final  String name;
/// このワールドを最後に訪れた日時
@override final  DateTime visitedAt;

/// Create a copy of World
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorldCopyWith<_World> get copyWith => __$WorldCopyWithImpl<_World>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WorldToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'World'))
    ..add(DiagnosticsProperty('id', id))..add(DiagnosticsProperty('name', name))..add(DiagnosticsProperty('visitedAt', visitedAt));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _World&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.visitedAt, visitedAt) || other.visitedAt == visitedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,visitedAt);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'World(id: $id, name: $name, visitedAt: $visitedAt)';
}


}

/// @nodoc
abstract mixin class _$WorldCopyWith<$Res> implements $WorldCopyWith<$Res> {
  factory _$WorldCopyWith(_World value, $Res Function(_World) _then) = __$WorldCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, DateTime visitedAt
});




}
/// @nodoc
class __$WorldCopyWithImpl<$Res>
    implements _$WorldCopyWith<$Res> {
  __$WorldCopyWithImpl(this._self, this._then);

  final _World _self;
  final $Res Function(_World) _then;

/// Create a copy of World
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? visitedAt = null,}) {
  return _then(_World(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,visitedAt: null == visitedAt ? _self.visitedAt : visitedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
