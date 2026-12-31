import 'package:explore_egypt/features/auth/login/domain/usecases/login_usecase.dart';
import 'package:explore_egypt/features/auth/login/presentation/login_cubit/login_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this._loginUseCase) : super(const LoginInitial());

  final LoginUseCase _loginUseCase;
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  Future<void> login() async {
    emit(const LoginLoading());
    final result = await _loginUseCase(
      LoginParams(
        email: emailController.text,
        password: passwordController.text,
      ),
    );

    result.fold(
      (failure) => emit(LoginFailure(failure.message)),
      (entity) => emit(LoginSuccess(entity.name)),
    );
  }

  @override
  Future<void> close() {
    emailController.dispose();
    passwordController.dispose();
    return super.close();
  }
}
