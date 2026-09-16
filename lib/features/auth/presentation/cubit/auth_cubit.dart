import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:e_commerce/features/auth/data/model/auth_model.dart';
import 'package:e_commerce/features/auth/data/repo/auth_repo.dart';
import 'package:e_commerce/features/auth/presentation/cubit/auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitialState());

  // Login
  Future<void> login({required String email, required String password}) async {
    emit(AuthLoadingState());

    final user = UserModel(email: email, password: password);

    final result = await AuthRepo.login(user);

    if (result != null) {
      emit(AuthSuccessState());
    } else {
      emit(AuthErrorState(error: 'Login failed'));
    }
  }

  // Register
  Future<void> register({
    required String name,
    required String email,
    required String password,
  }) async {
    emit(AuthLoadingState());

    final user = UserModel(name: name, email: email, password: password);

    final result = await AuthRepo.register(user);

    if (result != null) {
      emit(AuthSuccessState());
    } else {
      emit(AuthErrorState(error: 'Registration failed'));
    }
  }
}
