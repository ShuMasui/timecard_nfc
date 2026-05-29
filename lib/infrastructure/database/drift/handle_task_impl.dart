import 'package:drift/drift.dart';
import 'package:timecard_nfc/domain/entities/task.dart';
import 'package:timecard_nfc/domain/repositories/handle_task_repository.dart';
import 'tables/tables.dart';

class HandleTaskImpl implements HandleTaskRepository {
  @override
  Future<void> create() {
    // TODO: implement create
    throw UnimplementedError();
  }

  @override
  Future<void> delete(int id) {
    // TODO: implement delete
    throw UnimplementedError();
  }

  @override
  Future<bool> hasDuplicate() {
    // TODO: implement hasDuplicate
    throw UnimplementedError();
  }

  @override
  Future<Task> read(int id) {
    // TODO: implement read
    throw UnimplementedError();
  }

  @override
  Future<void> update(Task t) {
    // TODO: implement update
    throw UnimplementedError();
  }

  @override
  Stream<List<Task>> watchAllEntries() {
    // TODO: implement watchAllEntries
    throw UnimplementedError();
  }
}
