import 'package:timecard_nfc/domain/entities/result.dart';

abstract class HandleDatabaseRepository<T> {
  /// 対象のテーブルにT型のデータを追加します
  Future<Result<void>> create(T add);

  /// 対象のテーブルからidに対応するデータを取り出します
  Future<Result<T>> read(int id);

  /// 対象のテーブルに対して、T型のデータが持つidに対応するデータを引数で更新します
  Future<Result<void>> update(T t);

  /// 対象のテーブルからidに対応するデータを削除します
  Future<Result<void>> delete(int id);

  /// 対象のテーブルの全データの変更に対応するStreamを返します
  Stream<List<T>> watchAllEntries();

  /// 対象のテーブルにT型のデータが重複していないかをチェックします
  Future<Result<bool>> hasDuplicate(T t);
}
