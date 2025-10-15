import 'package:dio/dio.dart';
import 'package:e_commerce/features/home/data/models/products/products.dart';
import 'package:e_commerce/features/home/data/networking/api_error_handler.dart';
import 'package:e_commerce/features/home/data/networking/api_result.dart';
import 'package:e_commerce/features/home/data/web_service/product_web_service.dart';

class HomeRepo {
  final ProductWebService service;
  HomeRepo({required this.service});

   Future<ApiResult> getProducts() async {
    try {
      final Response? response = await service.getProductsResponse();
      final dynamic data = response?.data;
      List<Products> products = [];
      if (data != null && data["products"] != null) {
        for (var product in data["products"]) {
          products.add(Products.fromJson(product));
        }
      }
      return ApiSuccess(data: products);
    } catch (e) {
      return ApiError(error: ApiErrorHandler.handle(e));
    }
  }
}
