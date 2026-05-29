import 'package:freezed_annotation/freezed_annotation.dart';

part 'nfc_tag.freezed.dart';
part 'nfc_tag.g.dart';

@freezed
abstract class NfcTag with _$NfcTag {
  const factory NfcTag({
    required int id,
    required String idm,
    required DateTime addedAt,
  }) = _NfcTag;

  factory NfcTag.fromJson(Map<String, Object?> json) => _$NfcTagFromJson(json);
}
