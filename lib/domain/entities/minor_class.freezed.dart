// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'minor_class.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MinorClass {

 int get id; String get name; int get majorClassId; DateTime get createdAt; bool get isDeletable;
/// Create a copy of MinorClass
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MinorClassCopyWith<MinorClass> get copyWith => _$MinorClassCopyWithImpl<MinorClass>(this as MinorClass, _$identity);

  /// Serializes this MinorClass to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MinorClass&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.majorClassId, majorClassId) || other.majorClassId == majorClassId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.isDeletable, isDeletable) || other.isDeletable == isDeletable));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,majorClassId,createdAt,isDeletable);

@override
String toString() {
  return 'MinorClass(id: $id, name: $name, majorClassId: $majorClassId, createdAt: $createdAt, isDeletable: $isDeletable)';
}


}

/// @nodoc
abstract mixin class $MinorClassCopyWith<$Res>  {
  factory $MinorClassCopyWith(MinorClass value, $Res Function(MinorClass) _then) = _$MinorClassCopyWithImpl;
@useResult
$Res call({
 int id, String name, int majorClassId, DateTime createdAt, bool isDeletable
});




}
/// @nodoc
class _$MinorClassCopyWithImpl<$Res>
    implements $MinorClassCopyWith<$Res> {
  _$MinorClassCopyWithImpl(this._self, this._then);

  final MinorClass _self;
  final $Res Function(MinorClass) _then;

/// Create a copy of MinorClass
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? majorClassId = null,Object? createdAt = null,Object? isDeletable = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,majorClassId: null == majorClassId ? _self.majorClassId : majorClassId // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeletable: null == isDeletable ? _self.isDeletable : isDeletable // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [MinorClass].
extension MinorClassPatterns on MinorClass {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MinorClass value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MinorClass() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MinorClass value)  $default,){
final _that = this;
switch (_that) {
case _MinorClass():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MinorClass value)?  $default,){
final _that = this;
switch (_that) {
case _MinorClass() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  int majorClassId,  DateTime createdAt,  bool isDeletable)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MinorClass() when $default != null:
return $default(_that.id,_that.name,_that.majorClassId,_that.createdAt,_that.isDeletable);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  int majorClassId,  DateTime createdAt,  bool isDeletable)  $default,) {final _that = this;
switch (_that) {
case _MinorClass():
return $default(_that.id,_that.name,_that.majorClassId,_that.createdAt,_that.isDeletable);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  int majorClassId,  DateTime createdAt,  bool isDeletable)?  $default,) {final _that = this;
switch (_that) {
case _MinorClass() when $default != null:
return $default(_that.id,_that.name,_that.majorClassId,_that.createdAt,_that.isDeletable);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MinorClass implements MinorClass {
  const _MinorClass({required this.id, required this.name, required this.majorClassId, required this.createdAt, required this.isDeletable});
  factory _MinorClass.fromJson(Map<String, dynamic> json) => _$MinorClassFromJson(json);

@override final  int id;
@override final  String name;
@override final  int majorClassId;
@override final  DateTime createdAt;
@override final  bool isDeletable;

/// Create a copy of MinorClass
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MinorClassCopyWith<_MinorClass> get copyWith => __$MinorClassCopyWithImpl<_MinorClass>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MinorClassToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MinorClass&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.majorClassId, majorClassId) || other.majorClassId == majorClassId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.isDeletable, isDeletable) || other.isDeletable == isDeletable));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,majorClassId,createdAt,isDeletable);

@override
String toString() {
  return 'MinorClass(id: $id, name: $name, majorClassId: $majorClassId, createdAt: $createdAt, isDeletable: $isDeletable)';
}


}

/// @nodoc
abstract mixin class _$MinorClassCopyWith<$Res> implements $MinorClassCopyWith<$Res> {
  factory _$MinorClassCopyWith(_MinorClass value, $Res Function(_MinorClass) _then) = __$MinorClassCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, int majorClassId, DateTime createdAt, bool isDeletable
});




}
/// @nodoc
class __$MinorClassCopyWithImpl<$Res>
    implements _$MinorClassCopyWith<$Res> {
  __$MinorClassCopyWithImpl(this._self, this._then);

  final _MinorClass _self;
  final $Res Function(_MinorClass) _then;

/// Create a copy of MinorClass
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? majorClassId = null,Object? createdAt = null,Object? isDeletable = null,}) {
  return _then(_MinorClass(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,majorClassId: null == majorClassId ? _self.majorClassId : majorClassId // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeletable: null == isDeletable ? _self.isDeletable : isDeletable // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
