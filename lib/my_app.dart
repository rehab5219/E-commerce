import 'package:e_commerce/core/router/routes.dart';
import 'package:e_commerce/core/services/local_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:e_commerce/core/router/app_router.dart';
import 'package:e_commerce/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:e_commerce/features/cart/presentation/cubit/cart_cubit.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final isLoggedIn = AppLocalStorage.getToken() != null;
    return MultiBlocProvider(
      providers: [
        BlocProvider<CartCubit>(create: (context) => CartCubit()),
        BlocProvider<AuthCubit>(create: (context) => AuthCubit()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'E-Commerce App',

        initialRoute: isLoggedIn ? Routes.home : Routes.login,
        onGenerateRoute: AppRouter().onGenerateRoute,
      ),
    );
  }
}
