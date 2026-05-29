// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'detected_log.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DetectedLog {

 int get id; String get idm; DateTime get createdAt;
/// Create a copy of DetectedLog
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DetectedLogCopyWith<DetectedLog> get copyWith => _$DetectedLogCopyWithImpl<DetectedLog>(this as DetectedLog, _$identity);

  /// Serializes this DetectedLog to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DetectedLog&&(identical(other.id, id) || other.id == id)&&(identical(other.idm, idm) || other.idm == idm)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,idm,createdAt);

@override
String toString() {
  return 'DetectedLog(id: $id, idm: $idm, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $DetectedLogCopyWith<$Res>  {
  factory $DetectedLogCopyWith(DetectedLog value, $Res Function(DetectedLog) _then) = _$DetectedLogCopyWithImpl;
@useResult
$Res call({
 int id, String idm, DateTime createdAt
});




}
/// @nodoc
class _$DetectedLogCopyWithImpl<$Res>
    implements $DetectedLogCopyWith<$Res> {
  _$DetectedLogCopyWithImpl(this._self, this._then);

  final DetectedLog _self;
  final $Res Function(DetectedLog) _then;

/// Create a copy of DetectedLog
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? idm = null,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,idm: null == idm ? _self.idm : idm // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [DetectedLog].
extension DetectedLogPatterns on DetectedLog {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DetectedLog value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DetectedLog() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DetectedLog value)  $default,){
final _that = this;
switch (_that) {
case _DetectedLog():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DetectedLog value)?  $default,){
final _that = this;
switch (_that) {
case _DetectedLog() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String idm,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DetectedLog() when $default != null:
return $default(_that.id,_that.idm,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String idm,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _DetectedLog():
return $default(_that.id,_that.idm,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String idm,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _DetectedLog() when $default != null:
return $default(_that.id,_that.idm,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DetectedLog implements DetectedLog {
  const _DetectedLog({required this.id, required this.idm, required this.createdAt});
  factory _DetectedLog.fromJson(Map<String, dynamic> json) => _$DetectedLogFromJson(json);

@override final  int id;
@override final  String idm;
@override final  DateTime createdAt;

/// Create a copy of DetectedLog
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DetectedLogCopyWith<_DetectedLog> get copyWith => __$DetectedLogCopyWithImpl<_DetectedLog>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DetectedLogToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DetectedLog&&(identical(other.id, id) || other.id == id)&&(identical(other.idm, idm) || other.idm == idm)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,idm,createdAt);

@override
String toString() {
  return 'DetectedLog(id: $id, idm: $idm, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$DetectedLogCopyWith<$Res> implements $DetectedLogCopyWith<$Res> {
  factory _$DetectedLogCopyWith(_DetectedLog value, $Res Function(_DetectedLog) _then) = __$DetectedLogCopyWithImpl;
@override @useResult
$Res call({
 int id, String idm, DateTime createdAt
});




}
/// @nodoc
class __$DetectedLogCopyWithImpl<$Res>
    implements _$DetectedLogCopyWith<$Res> {
  __$DetectedLogCopyWithImpl(this._self, this._then);

  final _DetectedLog _self;
  final $Res Function(_DetectedLog) _then;

/// Create a copy of DetectedLog
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? idm = null,Object? createdAt = null,}) {
  return _then(_DetectedLog(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,idm: null == idm ? _self.idm : idm // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
