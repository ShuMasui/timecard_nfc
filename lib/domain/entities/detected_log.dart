import 'package:freezed_annotation/freezed_annotation.dart';

part 'detected_log.freezed.dart';
part 'detected_log.g.dart';

@freezed
abstract class DetectedLog with _$DetectedLog {
  const factory DetectedLog({
    required int id,
    required String idm,
    required DateTime createdAt,
  }) = _DetectedLog;

  factory DetectedLog.fromJson(Map<String, Object?> json) =>
      _$DetectedLogFromJson(json);
}
