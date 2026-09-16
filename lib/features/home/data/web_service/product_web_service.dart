import 'package:dio/dio.dart';
import 'package:e_commerce/core/constants/endpoints.dart';
import 'package:e_commerce/core/services/dio_provider.dart';

class ProductWebService {
  Future<Response?> getProductsResponse() async {
    return await DioProvider.get(endpoint: AppEndpoints.products);
  }
}
