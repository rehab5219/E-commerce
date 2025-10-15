import 'package:dio/dio.dart';
import 'package:e_commerce/features/cart/manager/cubit/cart_cubit.dart';
import 'package:e_commerce/features/home/data/repo/home_repo.dart';
import 'package:e_commerce/features/home/data/web_service/product_web_service.dart';
import 'package:e_commerce/features/home/presentation/cubit/cubit/products_cubit.dart';
import 'package:e_commerce/features/home/presentation/pages/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<CartCubit>(create: (context) => CartCubit()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'E-Commerce App',
        home: BlocProvider(
          create:
              (context) => ProductsCubit(
                repo: HomeRepo(service: ProductWebService(dio: Dio())),
              )..getProductsResponse(),
          child: HomeScreen(),
        ),
      ),
    );
  }
}
