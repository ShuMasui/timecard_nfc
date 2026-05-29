import 'package:drift/drift.dart';

class DetectedLogs extends Table {
  IntColumn get id => integer().autoIncrement()();

  /// 検出されたNFCのidm
  TextColumn get idm => text().nullable()();

  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
