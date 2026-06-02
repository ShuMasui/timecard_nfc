// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Task _$TaskFromJson(Map<String, dynamic> json) => _Task(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  nfcTagId: (json['nfcTagId'] as num).toInt(),
  minorClassId: (json['minorClassId'] as num).toInt(),
  createdAt: DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$TaskToJson(_Task instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'nfcTagId': instance.nfcTagId,
  'minorClassId': instance.minorClassId,
  'createdAt': instance.createdAt.toIso8601String(),
};
