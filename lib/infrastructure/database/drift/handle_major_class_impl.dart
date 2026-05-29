import 'package:drift/drift.dart';
import 'package:timecard_nfc/domain/entities/major_class.dart';
import 'package:timecard_nfc/domain/repositories/handle_major_class_repository.dart';
import 'tables/tables.dart';

class HandleMajorClassImpl implements HandleMajorClassRepository {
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
  Future<MajorClass> read(int id) {
    // TODO: implement read
    throw UnimplementedError();
  }

  @override
  Future<void> update(MajorClass t) {
    // TODO: implement update
    throw UnimplementedError();
  }

  @override
  Stream<List<MajorClass>> watchAllEntries() {
    // TODO: implement watchAllEntries
    throw UnimplementedError();
  }
}
