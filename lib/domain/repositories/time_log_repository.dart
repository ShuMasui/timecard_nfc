import 'package:timecard_nfc/domain/entities/task.dart';
import 'package:timecard_nfc/domain/entities/task_log.dart';

abstract class TimeLogRepository {
  Future<TaskLog> startTimeLog(Task task);
  Future<void> stopTimeLog(TaskLog taskLog);
}
