import 'package:drift/drift.dart';
import 'package:timecard_nfc/domain/entities/result.dart';
import 'package:timecard_nfc/domain/entities/task.dart';
import 'package:timecard_nfc/domain/repositories/handle_task_repository.dart';
import 'tables/tables.dart';

class HandleTaskImpl implements HandleTaskRepository {
  @override
  Future<Result<void>> create(Task add) {
    // TODO: implement create
    throw UnimplementedError();
  }

  @override
  Future<Result<void>> delete(int id) {
    // TODO: implement delete
    throw UnimplementedError();
  }

  @override
  Future<Result<bool>> hasDuplicate(Task t) {
    // TODO: implement hasDuplicate
    throw UnimplementedError();
  }

  @override
  Future<Result<Task>> read(int id) {
    // TODO: implement read
    throw UnimplementedError();
  }

  @override
  Future<Result<void>> update(Task t) {
    // TODO: implement update
    throw UnimplementedError();
  }

  @override
  Stream<List<Task>> watchAllEntries() {
    // TODO: implement watchAllEntries
    throw UnimplementedError();
  }
}
