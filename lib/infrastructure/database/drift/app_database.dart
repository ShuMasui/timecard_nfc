import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:timecard_nfc/infrastructure/database/drift/tables/tables.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'dart:io';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [DetectedLogs, NfcTags, MajorClasses, MinorClasses, Tasks, TaskLogs],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  static LazyDatabase _openConnection() {
    return LazyDatabase(() async {
      final dbFolder = await getApplicationDocumentsDirectory();
      final file = File(p.join(dbFolder.path, 'db.sqlite'));
      return NativeDatabase.createInBackground(file, logStatements: true);
    });
  }
}
