import 'package:e_commerce/core/constants/app_local_storage_keys.dart';
import 'package:e_commerce/core/services/local_storage.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:e_commerce/features/auth/data/model/auth_model.dart';
import 'package:e_commerce/features/auth/data/repo/auth_repo.dart';
import 'package:e_commerce/features/auth/presentation/cubit/auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitialState());

  // Login
  Future<void> login({
    required String username,
    required String password,
  }) async {
    emit(AuthLoadingState());
    final user = await AuthRepo.login(
      UserModel(username: username, password: password),
    );
    print('USER: $user, accessToken: ${user?.accessToken}');
    if (user != null && user.accessToken != null) {
      print('Saving token: ${user.accessToken}');
      await AppLocalStorage.cacheData(
        AppLocalStorageKeys.accessToken,
        user.accessToken!,
      );
      print('Token immediately after save: ${AppLocalStorage.getToken()}');
      emit(AuthSuccessState());
    } else {
      emit(AuthErrorState(error: 'Login failed'));
    }
  }

  // Register
  Future<void> register({
    required String username,
    required String email,
    required String password,
  }) async {
    emit(AuthLoadingState());

    final user = UserModel(
      username: username,
      email: email,
      password: password,
    );

    final result = await AuthRepo.register(user);

    if (result != null) {
      emit(AuthSuccessState());
    } else {
      emit(AuthErrorState(error: 'Registration failed'));
    }
  }
}
