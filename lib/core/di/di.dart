import 'package:dio/dio.dart';
import 'package:e_commerce/core/networking/dio_factory.dart';
import 'package:e_commerce/features/auth/data/repo/auth_repo.dart';
import 'package:e_commerce/features/home/data/repo/home_repo.dart';
import 'package:e_commerce/features/home/data/web_service/product_web_service.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

void setupDependencies() {
  _setupAuth();
  _setupHome();
}

void _setupAuth() {
  getIt.registerSingleton<Dio>(DioFactory().dio);

  getIt.registerSingleton<AuthRepo>(AuthRepo());
}

void _setupHome() {
  getIt.registerSingleton<ProductWebService>(ProductWebService());

  getIt.registerSingleton<HomeRepo>(HomeRepo(getIt<ProductWebService>()));
}
