import 'package:drift/drift.dart';
import 'package:timecard_nfc/infrastructure/database/drift/app_database.dart';
import 'package:timecard_nfc/domain/entities/major_class.dart';
import 'package:timecard_nfc/domain/repositories/handle_major_class_repository.dart';
import 'package:timecard_nfc/domain/entities/result.dart';
import 'tables/tables.dart';
import 'package:timecard_nfc/domain/errors/errors.dart';
import 'package:get_it/get_it.dart';
import 'package:logger/logger.dart';

class HandleMajorClassImpl implements HandleMajorClassRepository {
  HandleMajorClassImpl._({required this._db, required this._logger});
  final AppDatabase _db;
  final Logger _logger;

  factory HandleMajorClassImpl.init({required AppDatabase db}) {
    final logger = GetIt.I<Logger>();
    logger.i('Initializing HandleMajorClassImpl');
    return HandleMajorClassImpl._(db: db, logger: logger);
  }

  /// MajorClassed テーブルに新しいレコードを追加する
  ///
  /// valiables:
  /// - [add] 追加する MajorClass オブジェクト
  ///     - name と isDeletable プロパティを使用してレコードを作成
  ///
  /// errors:
  /// - [RecordDuplicatedError] 同じ name を持つ MajorClass が重複した場合に発生
  @override
  Future<Result<void>> create(MajorClass add) async {
    Result response = Result.loading();

    _logger.i('Try to create MajorClass');

    try {
      final record = MajorClassesCompanion.insert(
        name: add.name,
        isDeletable: Value(add.isDeletable),
      );

      // 重複チェックして、重複があれば例外を投げる
      final flag = await hasDuplicate(add);
      if (flag.status == ResultStatus.success && flag.value == true) {
        throw RecordDuplicatedError('${add.name} という MajorClass は既に存在しています');
      }

      await _db.into(_db.majorClasses).insert(record);

      _logger.i('MajorClass の登録に成功しました');

      response = Result.success(value: null);
    } catch (e) {
      _logger.e('なんらかの理由でエラーが発生しました\n$e');
      response = Result.failure(e.toString());
    }

    // ローディング状態のまま返すことはないはずなので、もしそうなっていたら例外を投げる
    if (response.status == ResultStatus.loading) {
      throw Exception('処理方法に問題があります');
    }

    return Future.value(response);
  }

  /// MajorClassed テーブルからレコードを削除する
  ///
  /// valiables:
  /// - [id] 削除する MajorClass の id を指定
  ///
  /// errors:
  /// - 指定された id の MajorClass 存在しない場合にエラーが発生する
  @override
  Future<Result<void>> delete(int id) async {
    Result response = Result.loading();

    _logger.i('MajorClass の削除を試みます');

    try {
      // 実行と、クエリの作成を分離し、エラー箇所を特定しやすくするための変数への代入を行っている
      final deleteQuery = _db.delete(_db.majorClasses)
        ..where((r) => r.id.equals(id));

      // 削除するためのクエリーを発行したのちに、それを実行する
      await deleteQuery.go();

      // クエリーの実行が成功したら、成功のレスポンスを返す
      _logger.i('MajorClass の削除に成功しました');
      response = Result.success(value: null);
    } catch (e) {
      _logger.e('なんらかの理由でエラーが発生しました\n$e');
      response = Result.failure(e.toString());
    }

    // ローディング状態のまま返すことはないはずなので、もしそうなっていたら例外を投げる
    if (response.status == ResultStatus.loading) {
      throw Exception('処理方法に問題があります');
    }

    return Future.value(response);
  }

  /// MajorClasses テーブルに同じ name を持つレコードが存在するのかをチェックする
  ///
  /// valiables:
  /// - [t] チェック対象の MajorClass オブジェクト
  ///     - name プロパティを使用して、同じ name を持つレコードが存在するかをチェックする
  ///
  /// errors:
  /// - クエリーの実行に失敗した場合にエラーが発生する
  @override
  Future<Result<bool>> hasDuplicate(MajorClass t) async {
    Result<bool> response = Result<bool>.loading();

    _logger.i('MajorClasses における重複チェックを始めます');

    try {
      final query = _db.select(_db.majorClasses)
        ..where((r) => r.name.equals(t.name));

      final result = await query.getSingleOrNull();

      // クエリの実行が成功した場合、null は重複した行がなかったことを示し、null 出ない場合は重複したが用が存在したことを示す
      if (result == null) {
        response = Result.success(value: false);
      } else {
        response = Result.success(value: true);
      }
    } catch (e) {
      _logger.e('なんらかの理由でエラーが発生しました\n$e');
      response = Result.failure(e.toString(), value: false);
    }

    // ローディング状態のまま返すことはないはずなので、もしそうなっていたら例外を投げる
    if (response.status == ResultStatus.loading) {
      throw Exception('処理方法に問題があります');
    }

    return Future.value(response);
  }

  /// MajorClasses テーブルから提供された id に対応するレコードを読み取る
  ///
  /// valiables:
  /// - [id] 読み取る MajorClass の id を指定
  ///
  /// errors:
  /// - 指定された id　のMajorClassesが存在しない場合にエラーが発生する
  /// - クエリーの実行に失敗した場合にエラーが発生する
  @override
  Future<Result<MajorClass>> read(int id) async {
    Result<MajorClass> response = Result<MajorClass>.loading();

    _logger.i('MajorClass の読み込みを試みます: id = $id');

    try {
      final query = _db.select(_db.majorClasses)..where((r) => r.id.equals(id));

      final result = await query.getSingleOrNull();

      if (result == null) {
        _logger.w('指定された id の MajorClass は存在しませんでした: id = $id');
        response = Result.failure('指定された id の MajorClass は存在しませんでした');
      } else {
        final majorClass = MajorClass(
          id: result.id,
          name: result.name,
          createdAt: result.createdAt,
          isDeletable: result.isDeletable,
        );

        _logger.i('MajorClassの読み込みに成功しました');

        response = Result.success(value: majorClass);
      }
    } catch (e) {
      _logger.e('なんらかの理由でエラーが発生しました\n$e');
      response = Result.failure(e.toString());
    }

    // ローディング状態のまま返すことはないはずなので、もしそうなっていたら例外を投げる
    if (response.status == ResultStatus.loading) {
      throw Exception('処理方法に問題があります');
    }

    return Future.value(response);
  }

  /// MajorClasses テーブルのレコードを更新する
  ///
  /// valiables:
  /// - [t] 更新する MajorClass オブジェクト
  ///    - id プロパティを使用して、更新するレコードを特定する
  ///
  ///
  /// errors:
  /// - 指定された id の MajorClass が存在しない場合にエラーが発生する
  /// - クエリーの実行に失敗した場合にエラーが発生する
  @override
  Future<Result<void>> update(MajorClass t) async {
    _logger.i('MajorClass の更新を試みます: id = ${t.id}');

    Result<void> response = Result<void>.loading();

    try {
      final updateCompanion = MajorClassesCompanion(name: Value(t.name));

      final updateQuery = _db.update(_db.majorClasses)
        ..where((r) => r.id.equals(t.id));

      final rowsAffected = await updateQuery.write(updateCompanion);

      if (rowsAffected == 0) {
        _logger.w('指定された id の MajorClass は存在しませんでした: id = ${t.id}');
        response = Result.failure('指定された id の MajorClass は存在しませんでした');
      } else if (rowsAffected > 1) {
        _logger.i('MajorClass の更新に成功しました: id = ${t.id}');
        response = Result.success(value: null);
      } else {
        _logger.w(
          '複数の行が更新されました。これは予期しない動作です: id = ${t.id}, rowsAffected = $rowsAffected',
        );
        response = Result.success(value: null);
      }
    } catch (e) {
      _logger.e('なんらかの理由でエラーが発生しました\n$e');
      response = Result.failure(e.toString());
    }

    if (response.status == ResultStatus.loading) {
      throw Exception('処理方法に問題があります');
    }

    return Future.value(response);
  }

  /// MajorClasses テーブルの全てのレコードを監視するストリームを提供する
  @override
  Stream<List<MajorClass>> watchAllEntries() {
    // クエリーを実行し、List<MajorClassData> 型のストリームを取得
    // その後、そのストリームのデータのに対してmapを実行
    // するとmapの中でList<MajorClassData> 型の rows を受け取ることができる
    // その rows をさらに map して、各行を MajorClass 型のオブジェクトに変換する
    // 最終的に、List<MajorClass> 型のストリームが返される
    return _db.select(_db.majorClasses).watch().map((rows) {
      return rows.map((row) {
        return MajorClass(
          id: row.id,
          name: row.name,
          createdAt: row.createdAt,
          isDeletable: row.isDeletable,
        );
      }).toList();
    });
  }
}
