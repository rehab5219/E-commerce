import 'package:e_commerce/core/router/routes.dart';
import 'package:e_commerce/features/auth/presentation/pages/login_page.dart';
import 'package:e_commerce/features/home/data/repo/home_repo.dart';
import 'package:e_commerce/features/home/data/web_service/product_web_service.dart';
import 'package:e_commerce/features/home/presentation/cubit/products_cubit.dart';
import 'package:e_commerce/features/home/presentation/pages/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppRouter {
  Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.login:
        return MaterialPageRoute(builder: (context) => const LoginPage());

      case Routes.home:
        return MaterialPageRoute(
          builder:
              (context) => BlocProvider(
                create:
                    (context) =>
                        ProductsCubit(HomeRepo(ProductWebService()))
                          ..getProductsResponse(),
                child: const HomeScreen(),
              ),
        );

      default:
        return MaterialPageRoute(
          builder:
              (context) =>
                  const Scaffold(body: Center(child: Text('No Route'))),
        );
    }
  }
}
