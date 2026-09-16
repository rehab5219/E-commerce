import 'package:e_commerce/core/networking/api_error_handler.dart';
import 'package:e_commerce/core/networking/api_error_model.dart';

class ApiResult<T> {
  ApiResult._();
  factory ApiResult.success(T data) => ApiSuccess<T>(data);
  factory ApiResult.error(Object e) => ApiError<T>(ApiErrorHandler.handle(e));
  when({
    required Function(T data) onSuccess,
    required Function(ApiErrorModel error) onError,
  }) {
    if (this is ApiSuccess<T>) {
      return onSuccess((this as ApiSuccess<T>).data);
    } else {
      return onError(ApiErrorHandler.handle((this as ApiError).error));
    }
  }
}

class ApiSuccess<T> extends ApiResult<T> {
  final T data;
  ApiSuccess(this.data) : super._();
}

class ApiError<T> extends ApiResult<T> {
  final ApiErrorModel error;
  ApiError(this.error) : super._();
}
