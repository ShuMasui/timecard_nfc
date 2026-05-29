import 'package:drift/drift.dart';
import 'nfc_tags.dart';
import 'minor_classes.dart';

class Tasks extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get name => text()();

  /// nfc_tags の id への外部参照
  IntColumn get nfcTagId => integer().references(NfcTags, #id)();

  /// minor_classes の id への外部参照
  IntColumn get minorClassId => integer().references(MinorClasses, #id)();

  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
