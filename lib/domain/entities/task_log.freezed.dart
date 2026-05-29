// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'task_log.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TaskLog {

 int get id; int get taskId; DateTime get startedAt; DateTime? get endedAt;
/// Create a copy of TaskLog
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TaskLogCopyWith<TaskLog> get copyWith => _$TaskLogCopyWithImpl<TaskLog>(this as TaskLog, _$identity);

  /// Serializes this TaskLog to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TaskLog&&(identical(other.id, id) || other.id == id)&&(identical(other.taskId, taskId) || other.taskId == taskId)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.endedAt, endedAt) || other.endedAt == endedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,taskId,startedAt,endedAt);

@override
String toString() {
  return 'TaskLog(id: $id, taskId: $taskId, startedAt: $startedAt, endedAt: $endedAt)';
}


}

/// @nodoc
abstract mixin class $TaskLogCopyWith<$Res>  {
  factory $TaskLogCopyWith(TaskLog value, $Res Function(TaskLog) _then) = _$TaskLogCopyWithImpl;
@useResult
$Res call({
 int id, int taskId, DateTime startedAt, DateTime? endedAt
});




}
/// @nodoc
class _$TaskLogCopyWithImpl<$Res>
    implements $TaskLogCopyWith<$Res> {
  _$TaskLogCopyWithImpl(this._self, this._then);

  final TaskLog _self;
  final $Res Function(TaskLog) _then;

/// Create a copy of TaskLog
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? taskId = null,Object? startedAt = null,Object? endedAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,taskId: null == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as int,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,endedAt: freezed == endedAt ? _self.endedAt : endedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [TaskLog].
extension TaskLogPatterns on TaskLog {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TaskLog value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TaskLog() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TaskLog value)  $default,){
final _that = this;
switch (_that) {
case _TaskLog():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TaskLog value)?  $default,){
final _that = this;
switch (_that) {
case _TaskLog() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int taskId,  DateTime startedAt,  DateTime? endedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TaskLog() when $default != null:
return $default(_that.id,_that.taskId,_that.startedAt,_that.endedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int taskId,  DateTime startedAt,  DateTime? endedAt)  $default,) {final _that = this;
switch (_that) {
case _TaskLog():
return $default(_that.id,_that.taskId,_that.startedAt,_that.endedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int taskId,  DateTime startedAt,  DateTime? endedAt)?  $default,) {final _that = this;
switch (_that) {
case _TaskLog() when $default != null:
return $default(_that.id,_that.taskId,_that.startedAt,_that.endedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TaskLog implements TaskLog {
  const _TaskLog({required this.id, required this.taskId, required this.startedAt, this.endedAt});
  factory _TaskLog.fromJson(Map<String, dynamic> json) => _$TaskLogFromJson(json);

@override final  int id;
@override final  int taskId;
@override final  DateTime startedAt;
@override final  DateTime? endedAt;

/// Create a copy of TaskLog
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TaskLogCopyWith<_TaskLog> get copyWith => __$TaskLogCopyWithImpl<_TaskLog>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TaskLogToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TaskLog&&(identical(other.id, id) || other.id == id)&&(identical(other.taskId, taskId) || other.taskId == taskId)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.endedAt, endedAt) || other.endedAt == endedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,taskId,startedAt,endedAt);

@override
String toString() {
  return 'TaskLog(id: $id, taskId: $taskId, startedAt: $startedAt, endedAt: $endedAt)';
}


}

/// @nodoc
abstract mixin class _$TaskLogCopyWith<$Res> implements $TaskLogCopyWith<$Res> {
  factory _$TaskLogCopyWith(_TaskLog value, $Res Function(_TaskLog) _then) = __$TaskLogCopyWithImpl;
@override @useResult
$Res call({
 int id, int taskId, DateTime startedAt, DateTime? endedAt
});




}
/// @nodoc
class __$TaskLogCopyWithImpl<$Res>
    implements _$TaskLogCopyWith<$Res> {
  __$TaskLogCopyWithImpl(this._self, this._then);

  final _TaskLog _self;
  final $Res Function(_TaskLog) _then;

/// Create a copy of TaskLog
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? taskId = null,Object? startedAt = null,Object? endedAt = freezed,}) {
  return _then(_TaskLog(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,taskId: null == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as int,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,endedAt: freezed == endedAt ? _self.endedAt : endedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
