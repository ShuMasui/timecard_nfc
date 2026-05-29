// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'nfc_tag.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NfcTag _$NfcTagFromJson(Map<String, dynamic> json) => _NfcTag(
  id: (json['id'] as num).toInt(),
  idm: json['idm'] as String,
  addedAt: DateTime.parse(json['addedAt'] as String),
);

Map<String, dynamic> _$NfcTagToJson(_NfcTag instance) => <String, dynamic>{
  'id': instance.id,
  'idm': instance.idm,
  'addedAt': instance.addedAt.toIso8601String(),
};
