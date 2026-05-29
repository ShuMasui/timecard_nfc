abstract class HandleDatabaseRepository<T> {
  Future<void> create();
  Future<T> read(int id);
  Future<void> update(T t);
  Future<void> delete(int id);
  Stream<List<T>> watchAllEntries();
  Future<bool> hasDuplicate();
}
