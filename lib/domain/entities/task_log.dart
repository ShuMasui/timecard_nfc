import 'package:freezed_annotation/freezed_annotation.dart';

part 'task_log.freezed.dart';
part 'task_log.g.dart';

@freezed
abstract class TaskLog with _$TaskLog {
  const factory TaskLog({
    required int id,
    required int taskId,
    required DateTime startedAt,
    DateTime? endedAt,
  }) = _TaskLog;

  factory TaskLog.fromJson(Map<String, dynamic> json) =>
      _$TaskLogFromJson(json);
}
