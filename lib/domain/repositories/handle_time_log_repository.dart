import 'package:timecard_nfc/domain/entities/task.dart';
import 'package:timecard_nfc/domain/entities/task_log.dart';
import 'package:timecard_nfc/domain/entities/result.dart';
import 'handle_database_respository.dart';

abstract class HandleTimeLogRepository
    extends HandleDatabaseRepository<TaskLog> {
  Future<Result<TaskLog>> startTimeLog(Task task);
  Future<Result<void>> stopTimeLog(TaskLog taskLog);
}
