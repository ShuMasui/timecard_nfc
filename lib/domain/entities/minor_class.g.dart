// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'minor_class.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MinorClass _$MinorClassFromJson(Map<String, dynamic> json) => _MinorClass(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  majorClassId: (json['majorClassId'] as num).toInt(),
  createdAt: DateTime.parse(json['createdAt'] as String),
  isDeletable: json['isDeletable'] as bool,
);

Map<String, dynamic> _$MinorClassToJson(_MinorClass instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'majorClassId': instance.majorClassId,
      'createdAt': instance.createdAt.toIso8601String(),
      'isDeletable': instance.isDeletable,
    };
