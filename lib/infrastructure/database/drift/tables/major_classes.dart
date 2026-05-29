import 'package:drift/drift.dart';

class MajorClasses extends Table {
  IntColumn get id => integer().autoIncrement()();

  /// 大分類の名称
  TextColumn get name => text().unique()();

  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  /// 消して良いエントリかの宣言
  BoolColumn get isDeletable => boolean().withDefault(const Constant(false))();
}
