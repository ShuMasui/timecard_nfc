import 'package:timecard_nfc/domain/entities/task.dart';
import 'package:timecard_nfc/domain/entities/task_log.dart';
import 'package:timecard_nfc/domain/repositories/handle_time_log_repository.dart';
import 'package:drift/drift.dart';
import './tables/tables.dart';

class HandleTimeLogImpl implements HandleTimeLogRepository {
  @override
  Future<TaskLog> startTimeLog(Task task) {
    // TODO: implement startTimeLog
    throw UnimplementedError();
  }

  @override
  Future<void> stopTimeLog(TaskLog taskLog) {
    // TODO: implement stopTimeLog
    throw UnimplementedError();
  }
}
