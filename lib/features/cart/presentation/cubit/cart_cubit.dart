import 'package:bloc/bloc.dart';
import 'package:e_commerce/features/cart/model/cart_item.dart';
import 'package:flutter/material.dart';

part 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  final List<CartItem> _cartItems = [];

  CartCubit() : super(CartInitial());

  void addItemToCart(CartItem item) {
    emit(CartLoading());
    try {
      _cartItems.add(item);
      emit(CartLoaded(items: List.from(_cartItems)));
    } catch (e) {
      emit(CartError('Failed to add item to cart: $e'));
    }
  }

  void removeItemFromCart(CartItem item) {
    emit(CartLoading());
    try {
      _cartItems.remove(item);
      emit(CartLoaded(items: List.from(_cartItems)));
    } catch (e) {
      emit(CartError('Failed to remove item from cart: $e'));
    }
  }
}
