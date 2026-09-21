import 'package:e_commerce/core/services/dio_provider.dart';
import 'package:e_commerce/core/services/local_storage.dart';
import 'package:flutter/material.dart';
import 'package:e_commerce/my_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppLocalStorage.init();
  DioProvider.init();
  runApp(const MyApp());
}
