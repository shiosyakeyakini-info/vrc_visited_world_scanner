// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'scan_settings_notifier.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ScanSettings {

/// スキャン対象ディレクトリ (null = VRChatデフォルトパス)
 String? get scanPath;
/// Create a copy of ScanSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ScanSettingsCopyWith<ScanSettings> get copyWith => _$ScanSettingsCopyWithImpl<ScanSettings>(this as ScanSettings, _$identity);

  /// Serializes this ScanSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScanSettings&&(identical(other.scanPath, scanPath) || other.scanPath == scanPath));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,scanPath);

@override
String toString() {
  return 'ScanSettings(scanPath: $scanPath)';
}


}

/// @nodoc
abstract mixin class $ScanSettingsCopyWith<$Res>  {
  factory $ScanSettingsCopyWith(ScanSettings value, $Res Function(ScanSettings) _then) = _$ScanSettingsCopyWithImpl;
@useResult
$Res call({
 String? scanPath
});




}
/// @nodoc
class _$ScanSettingsCopyWithImpl<$Res>
    implements $ScanSettingsCopyWith<$Res> {
  _$ScanSettingsCopyWithImpl(this._self, this._then);

  final ScanSettings _self;
  final $Res Function(ScanSettings) _then;

/// Create a copy of ScanSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? scanPath = freezed,}) {
  return _then(_self.copyWith(
scanPath: freezed == scanPath ? _self.scanPath : scanPath // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ScanSettings].
extension ScanSettingsPatterns on ScanSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ScanSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ScanSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ScanSettings value)  $default,){
final _that = this;
switch (_that) {
case _ScanSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ScanSettings value)?  $default,){
final _that = this;
switch (_that) {
case _ScanSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? scanPath)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ScanSettings() when $default != null:
return $default(_that.scanPath);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? scanPath)  $default,) {final _that = this;
switch (_that) {
case _ScanSettings():
return $default(_that.scanPath);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? scanPath)?  $default,) {final _that = this;
switch (_that) {
case _ScanSettings() when $default != null:
return $default(_that.scanPath);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ScanSettings implements ScanSettings {
  const _ScanSettings({this.scanPath});
  factory _ScanSettings.fromJson(Map<String, dynamic> json) => _$ScanSettingsFromJson(json);

/// スキャン対象ディレクトリ (null = VRChatデフォルトパス)
@override final  String? scanPath;

/// Create a copy of ScanSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ScanSettingsCopyWith<_ScanSettings> get copyWith => __$ScanSettingsCopyWithImpl<_ScanSettings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ScanSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ScanSettings&&(identical(other.scanPath, scanPath) || other.scanPath == scanPath));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,scanPath);

@override
String toString() {
  return 'ScanSettings(scanPath: $scanPath)';
}


}

/// @nodoc
abstract mixin class _$ScanSettingsCopyWith<$Res> implements $ScanSettingsCopyWith<$Res> {
  factory _$ScanSettingsCopyWith(_ScanSettings value, $Res Function(_ScanSettings) _then) = __$ScanSettingsCopyWithImpl;
@override @useResult
$Res call({
 String? scanPath
});




}
/// @nodoc
class __$ScanSettingsCopyWithImpl<$Res>
    implements _$ScanSettingsCopyWith<$Res> {
  __$ScanSettingsCopyWithImpl(this._self, this._then);

  final _ScanSettings _self;
  final $Res Function(_ScanSettings) _then;

/// Create a copy of ScanSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? scanPath = freezed,}) {
  return _then(_ScanSettings(
scanPath: freezed == scanPath ? _self.scanPath : scanPath // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
