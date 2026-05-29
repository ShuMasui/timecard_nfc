// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'detected_log.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DetectedLog _$DetectedLogFromJson(Map<String, dynamic> json) => _DetectedLog(
  id: (json['id'] as num).toInt(),
  idm: json['idm'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$DetectedLogToJson(_DetectedLog instance) =>
    <String, dynamic>{
      'id': instance.id,
      'idm': instance.idm,
      'createdAt': instance.createdAt.toIso8601String(),
    };
