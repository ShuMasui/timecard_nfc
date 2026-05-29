import 'package:drift/drift.dart';
import 'tasks.dart';

class TaskLogs extends Table {
  IntColumn get id => integer().autoIncrement()();

  /// tasks テーブルの id を参照する外部キー（int型）
  IntColumn get taskId => integer().references(Tasks, #id)();

  /// 開始時刻
  DateTimeColumn get startedAt => dateTime().withDefault(currentDateAndTime)();

  /// 終了時刻（nullであればアクティブ）
  DateTimeColumn get endedAt => dateTime().nullable()();
}
