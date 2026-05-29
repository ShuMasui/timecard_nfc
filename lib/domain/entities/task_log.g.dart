// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_log.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TaskLog _$TaskLogFromJson(Map<String, dynamic> json) => _TaskLog(
  id: (json['id'] as num).toInt(),
  taskId: (json['taskId'] as num).toInt(),
  startedAt: DateTime.parse(json['startedAt'] as String),
  endedAt: json['endedAt'] == null
      ? null
      : DateTime.parse(json['endedAt'] as String),
);

Map<String, dynamic> _$TaskLogToJson(_TaskLog instance) => <String, dynamic>{
  'id': instance.id,
  'taskId': instance.taskId,
  'startedAt': instance.startedAt.toIso8601String(),
  'endedAt': instance.endedAt?.toIso8601String(),
};
