// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'nfc_tag.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NfcTag {

 int get id; String get idm; DateTime get addedAt;
/// Create a copy of NfcTag
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NfcTagCopyWith<NfcTag> get copyWith => _$NfcTagCopyWithImpl<NfcTag>(this as NfcTag, _$identity);

  /// Serializes this NfcTag to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NfcTag&&(identical(other.id, id) || other.id == id)&&(identical(other.idm, idm) || other.idm == idm)&&(identical(other.addedAt, addedAt) || other.addedAt == addedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,idm,addedAt);

@override
String toString() {
  return 'NfcTag(id: $id, idm: $idm, addedAt: $addedAt)';
}


}

/// @nodoc
abstract mixin class $NfcTagCopyWith<$Res>  {
  factory $NfcTagCopyWith(NfcTag value, $Res Function(NfcTag) _then) = _$NfcTagCopyWithImpl;
@useResult
$Res call({
 int id, String idm, DateTime addedAt
});




}
/// @nodoc
class _$NfcTagCopyWithImpl<$Res>
    implements $NfcTagCopyWith<$Res> {
  _$NfcTagCopyWithImpl(this._self, this._then);

  final NfcTag _self;
  final $Res Function(NfcTag) _then;

/// Create a copy of NfcTag
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? idm = null,Object? addedAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,idm: null == idm ? _self.idm : idm // ignore: cast_nullable_to_non_nullable
as String,addedAt: null == addedAt ? _self.addedAt : addedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [NfcTag].
extension NfcTagPatterns on NfcTag {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NfcTag value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NfcTag() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NfcTag value)  $default,){
final _that = this;
switch (_that) {
case _NfcTag():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NfcTag value)?  $default,){
final _that = this;
switch (_that) {
case _NfcTag() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String idm,  DateTime addedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NfcTag() when $default != null:
return $default(_that.id,_that.idm,_that.addedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String idm,  DateTime addedAt)  $default,) {final _that = this;
switch (_that) {
case _NfcTag():
return $default(_that.id,_that.idm,_that.addedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String idm,  DateTime addedAt)?  $default,) {final _that = this;
switch (_that) {
case _NfcTag() when $default != null:
return $default(_that.id,_that.idm,_that.addedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NfcTag implements NfcTag {
  const _NfcTag({required this.id, required this.idm, required this.addedAt});
  factory _NfcTag.fromJson(Map<String, dynamic> json) => _$NfcTagFromJson(json);

@override final  int id;
@override final  String idm;
@override final  DateTime addedAt;

/// Create a copy of NfcTag
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NfcTagCopyWith<_NfcTag> get copyWith => __$NfcTagCopyWithImpl<_NfcTag>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NfcTagToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NfcTag&&(identical(other.id, id) || other.id == id)&&(identical(other.idm, idm) || other.idm == idm)&&(identical(other.addedAt, addedAt) || other.addedAt == addedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,idm,addedAt);

@override
String toString() {
  return 'NfcTag(id: $id, idm: $idm, addedAt: $addedAt)';
}


}

/// @nodoc
abstract mixin class _$NfcTagCopyWith<$Res> implements $NfcTagCopyWith<$Res> {
  factory _$NfcTagCopyWith(_NfcTag value, $Res Function(_NfcTag) _then) = __$NfcTagCopyWithImpl;
@override @useResult
$Res call({
 int id, String idm, DateTime addedAt
});




}
/// @nodoc
class __$NfcTagCopyWithImpl<$Res>
    implements _$NfcTagCopyWith<$Res> {
  __$NfcTagCopyWithImpl(this._self, this._then);

  final _NfcTag _self;
  final $Res Function(_NfcTag) _then;

/// Create a copy of NfcTag
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? idm = null,Object? addedAt = null,}) {
  return _then(_NfcTag(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,idm: null == idm ? _self.idm : idm // ignore: cast_nullable_to_non_nullable
as String,addedAt: null == addedAt ? _self.addedAt : addedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
