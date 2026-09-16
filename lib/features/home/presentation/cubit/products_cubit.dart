import 'package:e_commerce/core/networking/api_error_model.dart';
import 'package:e_commerce/features/home/data/models/products/products.dart';
import 'package:e_commerce/features/home/data/repo/home_repo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'products_state.dart';

class ProductsCubit extends Cubit<ProductsState> {
  ProductsCubit(this.repo) : super(ProductsInitial());
  final HomeRepo repo;
  getProductsResponse() async {
    emit(ProductsLoading());
    final result = await repo.getProducts();
    result.when(
      onSuccess: (data) {
        emit(ProductsLoaded(data));
      },
      onError: (e) {
        emit(ProductsError(e));
      },
    );
  }
}
