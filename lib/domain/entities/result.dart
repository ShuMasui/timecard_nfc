import 'package:freezed_annotation/freezed_annotation.dart';

part 'result.freezed.dart';

enum ResultStatus { success, failure, loading }

@freezed
abstract class Result<T> with _$Result<T> {
  const factory Result({
    T? value,
    required ResultStatus status,
    String? errorMessage,
  }) = _Result<T>;

  factory Result.success({required T value}) =>
      Result(value: value, status: ResultStatus.success);
  factory Result.failure(String errorMessage, {T? value}) =>
      Result(status: ResultStatus.failure, errorMessage: errorMessage);
  factory Result.loading() => Result(status: ResultStatus.loading);
}
