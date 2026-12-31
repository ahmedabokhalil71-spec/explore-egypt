import 'package:explore_egypt/features/auth/register/domain/register/usecases/register_usecase.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  final RegisterUseCase _registerUseCase;

  RegisterCubit(this._registerUseCase) : super(const RegisterInitial());

  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  Future<void> register({required bool acceptTerms}) async {
    if (formKey.currentState != null && !formKey.currentState!.validate()) {
      return;
    }

    if (passwordController.text != confirmPasswordController.text) {
      emit(const RegisterFailure('Passwords do not match.'));
      return;
    }

    if (!acceptTerms) {
      emit(
        const RegisterFailure('You must agree to the Terms and Conditions.'),
      );
      return;
    }

    emit(const RegisterLoading());

    final result = await _registerUseCase(
      RegisterParams(
        name: nameController.text.trim(),
        email: emailController.text.trim(),
        password: passwordController.text,
        passwordConfirmation: confirmPasswordController.text,
        acceptTerms: acceptTerms,
      ),
    );

    result.fold(
      (failure) => emit(RegisterFailure(failure.message)),
      (entity) => emit(RegisterSuccess(entity)),
    );
  }

  @override
  Future<void> close() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    return super.close();
  }
}
