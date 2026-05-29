import 'package:drift/drift.dart';
import 'package:timecard_nfc/domain/entities/minor_class.dart';
import 'package:timecard_nfc/domain/repositories/handle_minor_class_repository.dart';
import 'tables/tables.dart';

class HandleMinorClassImpl implements HandleMinorClassRepository {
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
  Future<MinorClass> read(int id) {
    // TODO: implement read
    throw UnimplementedError();
  }

  @override
  Future<void> update(MinorClass t) {
    // TODO: implement update
    throw UnimplementedError();
  }

  @override
  Stream<List<MinorClass>> watchAllEntries() {
    // TODO: implement watchAllEntries
    throw UnimplementedError();
  }
}
