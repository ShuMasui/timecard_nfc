import 'package:timecard_nfc/domain/entities/result.dart';
import 'package:timecard_nfc/domain/entities/task.dart';
import 'package:timecard_nfc/domain/entities/task_log.dart';
import 'package:timecard_nfc/domain/repositories/handle_time_log_repository.dart';
import 'package:drift/drift.dart';
import './tables/tables.dart';

class HandleTimeLogImpl implements HandleTimeLogRepository {
  @override
  Future<Result<void>> create(TaskLog add) {
    // TODO: implement create
    throw UnimplementedError();
  }

  @override
  Future<Result<void>> delete(int id) {
    // TODO: implement delete
    throw UnimplementedError();
  }

  @override
  Future<Result<TaskLog>> read(int id) {
    // TODO: implement read
    throw UnimplementedError();
  }

  @override
  Future<Result<TaskLog>> startTimeLog(Task task) {
    // TODO: implement startTimeLog
    throw UnimplementedError();
  }

  @override
  Future<Result<void>> stopTimeLog(TaskLog taskLog) {
    // TODO: implement stopTimeLog
    throw UnimplementedError();
  }

  @override
  Future<Result<void>> update(TaskLog t) {
    // TODO: implement update
    throw UnimplementedError();
  }

  @override
  Stream<List<TaskLog>> watchAllEntries() {
    // TODO: implement watchAllEntries
    throw UnimplementedError();
  }

  @override
  Future<Result<bool>> hasDuplicate(TaskLog t) {
    // TODO: implement hasDuplicate
    throw UnimplementedError();
  }
}
