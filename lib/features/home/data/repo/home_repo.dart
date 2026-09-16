import 'package:e_commerce/core/networking/api_error_handler.dart';
import 'package:e_commerce/core/networking/api_result.dart';
import 'package:e_commerce/features/home/data/models/products/products.dart';
import 'package:e_commerce/features/home/data/web_service/product_web_service.dart';

class HomeRepo {
  final ProductWebService service;

  HomeRepo(this.service);

  Future<ApiResult<List<Products>>> getProducts() async {
    try {
      final response = await service.getProductsResponse();

      final data = response?.data;

      if (data == null) {
        return ApiError(ApiErrorHandler.handle(Exception('No data found')));
      }

      final List productsJson = data['products'];

      final products =
          productsJson.map((product) => Products.fromJson(product)).toList();

      return ApiSuccess(products);
    } catch (e) {
      return ApiError(ApiErrorHandler.handle(e));
    }
  }
}
