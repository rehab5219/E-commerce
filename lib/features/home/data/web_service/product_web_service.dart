import 'package:dio/dio.dart';
import 'package:e_commerce/core/constants/endpoints.dart';
import 'package:e_commerce/core/services/dio_provider.dart';

class ProductWebService {
  final Dio dio;
  ProductWebService({required this.dio});
   Future<Response?> getProductsResponse() {
    dio..options.connectTimeout = Duration(seconds: 1);
    return DioProvider.get(endpoint: AppEndpoints.products);
  }
}
