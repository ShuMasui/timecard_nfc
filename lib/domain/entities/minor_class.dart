import 'package:freezed_annotation/freezed_annotation.dart';

part 'minor_class.freezed.dart';
part 'minor_class.g.dart';

@freezed
abstract class MinorClass with _$MinorClass {
  const factory MinorClass({
    required int id,
    required String name,
    required int majorClassId,
    required DateTime createdAt,
    required bool isDeletable,
  }) = _MinorClass;

  factory MinorClass.fromJson(Map<String, dynamic> json) =>
      _$MinorClassFromJson(json);
}
