import 'package:e_commerce/core/services/dio_provider.dart';
import 'package:flutter/material.dart';
import 'package:e_commerce/my_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  DioProvider.init();
  runApp(const MyApp());
}
