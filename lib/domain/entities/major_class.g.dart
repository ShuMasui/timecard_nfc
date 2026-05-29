// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'major_class.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MajorClass _$MajorClassFromJson(Map<String, dynamic> json) => _MajorClass(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
  isDeletable: json['isDeletable'] as bool,
);

Map<String, dynamic> _$MajorClassToJson(_MajorClass instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'createdAt': instance.createdAt.toIso8601String(),
      'isDeletable': instance.isDeletable,
    };
