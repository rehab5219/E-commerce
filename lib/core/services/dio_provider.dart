import 'package:dio/dio.dart';
import 'package:e_commerce/core/services/local_storage.dart';

class DioProvider {
  static Dio _dio = Dio();

  static void init() {
    _dio = Dio(BaseOptions(baseUrl: 'https://dummyjson.com/'));
  }

  static Future<Response> get({
    required String endpoint,
    Map<String, dynamic>? params,
    Map<String, dynamic>? headers,
  }) async {
    final token = AppLocalStorage.getToken();
    return await _dio.get(
      endpoint,
      queryParameters: params,
      options: Options(
        headers: {
          if (token != null) 'Authorization': 'Bearer $token',
          ...?headers,
        },
      ),
    );
  }

  static Future<Response> post({
    required String endpoint,
    Map<String, dynamic>? params,
    Map<String, dynamic>? headers,
  }) async {
    final token = AppLocalStorage.getToken();
    return await _dio.post(
      endpoint,
      data: params,
      options: Options(
        headers: {
          if (token != null) 'Authorization': 'Bearer $token',
          ...?headers,
        },
      ),
    );
  }
}
