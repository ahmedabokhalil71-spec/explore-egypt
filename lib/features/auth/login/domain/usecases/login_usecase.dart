import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:explore_egypt/core/errors/failures.dart';
import 'package:explore_egypt/features/auth/login/domain/entities/login_entity.dart';
import 'package:explore_egypt/features/auth/login/domain/repositories/login_repository.dart';

class LoginParams extends Equatable {
  const LoginParams({
    required this.email,
    required this.password,
  });

  final String email;
  final String password;

  @override
  List<Object?> get props => [email, password];
}

class LoginUseCase {
  const LoginUseCase(this._repository);

  final LoginRepository _repository;

  Future<Either<Failure, LoginEntity>> call(LoginParams params) {
    return _repository.login(params);
  }
}
