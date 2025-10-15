import 'package:bloc/bloc.dart';
import 'package:e_commerce/features/home/data/models/products/products.dart';
import 'package:e_commerce/features/home/data/networking/api_error_model.dart';
import 'package:e_commerce/features/home/data/repo/home_repo.dart';
import 'package:flutter/material.dart';
import 'dart:developer';

part 'products_state.dart';

class ProductsCubit extends Cubit<ProductsState> {
  ProductsCubit({required this.repo}) : super(ProductsInitial());
  final HomeRepo repo;
  getProductsResponse() async {
    log('getProductsResponse');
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
