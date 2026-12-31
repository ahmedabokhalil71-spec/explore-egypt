import 'package:dartz/dartz.dart';
import 'package:explore_egypt/core/errors/failures.dart';

import '../entities/register_entity.dart';
import '../repositories/register_repository.dart';

class RegisterUseCase {
  final RegisterRepository _repository;

  RegisterUseCase(this._repository);

  Future<Either<Failure, RegisterEntity>> call(RegisterParams params) {
    return _repository.register(params);
  }
}

class RegisterParams {
  final String name;
  final String email;
  final String password;
  final String passwordConfirmation;
  final bool acceptTerms;

  const RegisterParams({
    required this.name,
    required this.email,
    required this.password,
    required this.passwordConfirmation,
    required this.acceptTerms,
  });
}
