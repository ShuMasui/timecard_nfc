// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'major_class.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MajorClass {

 int get id; String get name; DateTime get createdAt; bool get isDeletable;
/// Create a copy of MajorClass
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MajorClassCopyWith<MajorClass> get copyWith => _$MajorClassCopyWithImpl<MajorClass>(this as MajorClass, _$identity);

  /// Serializes this MajorClass to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MajorClass&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.isDeletable, isDeletable) || other.isDeletable == isDeletable));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,createdAt,isDeletable);

@override
String toString() {
  return 'MajorClass(id: $id, name: $name, createdAt: $createdAt, isDeletable: $isDeletable)';
}


}

/// @nodoc
abstract mixin class $MajorClassCopyWith<$Res>  {
  factory $MajorClassCopyWith(MajorClass value, $Res Function(MajorClass) _then) = _$MajorClassCopyWithImpl;
@useResult
$Res call({
 int id, String name, DateTime createdAt, bool isDeletable
});




}
/// @nodoc
class _$MajorClassCopyWithImpl<$Res>
    implements $MajorClassCopyWith<$Res> {
  _$MajorClassCopyWithImpl(this._self, this._then);

  final MajorClass _self;
  final $Res Function(MajorClass) _then;

/// Create a copy of MajorClass
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? createdAt = null,Object? isDeletable = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeletable: null == isDeletable ? _self.isDeletable : isDeletable // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [MajorClass].
extension MajorClassPatterns on MajorClass {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MajorClass value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MajorClass() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MajorClass value)  $default,){
final _that = this;
switch (_that) {
case _MajorClass():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MajorClass value)?  $default,){
final _that = this;
switch (_that) {
case _MajorClass() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  DateTime createdAt,  bool isDeletable)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MajorClass() when $default != null:
return $default(_that.id,_that.name,_that.createdAt,_that.isDeletable);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  DateTime createdAt,  bool isDeletable)  $default,) {final _that = this;
switch (_that) {
case _MajorClass():
return $default(_that.id,_that.name,_that.createdAt,_that.isDeletable);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  DateTime createdAt,  bool isDeletable)?  $default,) {final _that = this;
switch (_that) {
case _MajorClass() when $default != null:
return $default(_that.id,_that.name,_that.createdAt,_that.isDeletable);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MajorClass implements MajorClass {
  const _MajorClass({required this.id, required this.name, required this.createdAt, required this.isDeletable});
  factory _MajorClass.fromJson(Map<String, dynamic> json) => _$MajorClassFromJson(json);

@override final  int id;
@override final  String name;
@override final  DateTime createdAt;
@override final  bool isDeletable;

/// Create a copy of MajorClass
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MajorClassCopyWith<_MajorClass> get copyWith => __$MajorClassCopyWithImpl<_MajorClass>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MajorClassToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MajorClass&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.isDeletable, isDeletable) || other.isDeletable == isDeletable));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,createdAt,isDeletable);

@override
String toString() {
  return 'MajorClass(id: $id, name: $name, createdAt: $createdAt, isDeletable: $isDeletable)';
}


}

/// @nodoc
abstract mixin class _$MajorClassCopyWith<$Res> implements $MajorClassCopyWith<$Res> {
  factory _$MajorClassCopyWith(_MajorClass value, $Res Function(_MajorClass) _then) = __$MajorClassCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, DateTime createdAt, bool isDeletable
});




}
/// @nodoc
class __$MajorClassCopyWithImpl<$Res>
    implements _$MajorClassCopyWith<$Res> {
  __$MajorClassCopyWithImpl(this._self, this._then);

  final _MajorClass _self;
  final $Res Function(_MajorClass) _then;

/// Create a copy of MajorClass
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? createdAt = null,Object? isDeletable = null,}) {
  return _then(_MajorClass(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeletable: null == isDeletable ? _self.isDeletable : isDeletable // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
