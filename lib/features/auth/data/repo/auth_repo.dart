import 'package:dio/dio.dart';
import 'package:e_commerce/core/constants/endpoints.dart';
import 'package:e_commerce/core/services/dio_provider.dart';
import 'package:e_commerce/features/auth/data/model/auth_model.dart';

class AuthRepo {
  static Future<UserModel?> register(UserModel user) async {
    try {
      var response = await DioProvider.post(
        endpoint: AppEndpoints.register,
        params: user.toJson(),
      );
      if (response.statusCode == 201) {
        return UserModel.fromJson(response.data);
      } else {
        print('Unexpected status: ${response.statusCode} - ${response.data}');
        return null;
      }
    } on DioException catch (e) {
      print('DioException: ${e.response?.statusCode} - ${e.response?.data}');
      print('Message: ${e.message}');
      return null;
    } catch (e) {
      print('Unknown error: $e');
      return null;
    }
  }

  static Future<UserModel?> login(UserModel user) async {
    try {
      var response = await DioProvider.post(
        endpoint: AppEndpoints.login,
        params: user.toJson(),
      );
      print('Login response: ${response.statusCode} - ${response.data}');
      if (response.statusCode == 200) {
        return UserModel.fromJson(response.data);
      } else {
        return null;
      }
    } on DioException catch (e) {
      print(
        'Login DioException: ${e.response?.statusCode} - ${e.response?.data}',
      );
      return null;
    }
  }
}
