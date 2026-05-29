import 'package:drift/drift.dart';

class NfcTags extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get idm => text()();

  // 挿入時に値がない場合、現在のシステム時刻をデフォルト値として設定する
  DateTimeColumn get addedAt => dateTime().withDefault(currentDateAndTime)();
}
