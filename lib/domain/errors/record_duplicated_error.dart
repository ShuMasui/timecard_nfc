class RecordDuplicatedError implements Exception {
  RecordDuplicatedError(this.message) : super();

  final String message;

  @override
  String toString() => 'RecordDuplicatedError: $message';
}
