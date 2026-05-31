import 'package:freezed_annotation/freezed_annotation.dart';

part 'api_result.freezed.dart';

@freezed
class ApiResult<T> with _$ApiResult<T> {
  const factory ApiResult.init() = _Init<T>;
  const factory ApiResult.loading() = _Loading<T>;
  const factory ApiResult.data(T data) = _Data<T>;
  const factory ApiResult.error(String message) = _Error<T>;
}
