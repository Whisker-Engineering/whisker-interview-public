import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:whisker_interview/core/models/failure.dart';

part 'result.codegen.freezed.dart';

@Freezed(genericArgumentFactories: true)
sealed class Result<T> with _$Result<T> {
  const factory Result.data(T data) = ResultData<T>;
  const factory Result.failure(Failure failure) = ResultFailure<T>;
}
