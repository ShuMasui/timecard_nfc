import 'package:drift/drift.dart';
import 'major_classes.dart';

class MinorClasses extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().unique()();
  IntColumn get majorClassId => integer().references(MajorClasses, #id)();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  BoolColumn get isDeletable => boolean().withDefault(const Constant(false))();
}
