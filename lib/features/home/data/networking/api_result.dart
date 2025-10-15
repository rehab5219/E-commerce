import 'package:e_commerce/features/home/data/networking/api_error_model.dart';

class ApiResult<T>{
  when({
    required Function(T data) onSuccess,
    required Function(ApiErrorModel error) onError,
  }){
    if(this is ApiSuccess){
      onSuccess((this as ApiSuccess).data);
    }else{
      return onError((this as ApiError).error);
    }
  }
}

class ApiSuccess<T> extends ApiResult<T>{
  final T data;
  ApiSuccess({required this.data});
}

class ApiError<T> extends ApiResult<T>{
  final ApiErrorModel error;
  ApiError({required this.error});
}
  