import 'package:drift/drift.dart';
import 'package:timecard_nfc/domain/entities/minor_class.dart';
import 'package:timecard_nfc/domain/entities/result.dart';
import 'package:timecard_nfc/domain/repositories/handle_minor_class_repository.dart';
import 'tables/tables.dart';

class HandleMinorClassImpl implements HandleMinorClassRepository {
  @override
  Future<Result<void>> create(MinorClass add) {
    // TODO: implement create
    throw UnimplementedError();
  }

  @override
  Future<Result<void>> delete(int id) {
    // TODO: implement delete
    throw UnimplementedError();
  }

  @override
  Future<Result<bool>> hasDuplicate(MinorClass t) {
    // TODO: implement hasDuplicate
    throw UnimplementedError();
  }

  @override
  Future<Result<MinorClass>> read(int id) {
    // TODO: implement read
    throw UnimplementedError();
  }

  @override
  Future<Result<void>> update(MinorClass t) {
    // TODO: implement update
    throw UnimplementedError();
  }

  @override
  Stream<List<MinorClass>> watchAllEntries() {
    // TODO: implement watchAllEntries
    throw UnimplementedError();
  }
}
