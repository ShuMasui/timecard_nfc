import 'package:freezed_annotation/freezed_annotation.dart';

part 'major_class.freezed.dart';
part 'major_class.g.dart';

@freezed
abstract class MajorClass with _$MajorClass {
  const factory MajorClass({
    required int id,
    required String name,
    required DateTime createdAt,
    required bool isDeletable,
  }) = _MajorClass;

  factory MajorClass.fromJson(Map<String, dynamic> json) =>
      _$MajorClassFromJson(json);
}
