import 'package:dartz/dartz.dart';
import 'package:explore_egypt/core/errors/failures.dart';
import 'package:explore_egypt/features/auth/login/domain/entities/login_entity.dart';
import 'package:explore_egypt/features/auth/login/domain/usecases/login_usecase.dart';

abstract class LoginRepository {
  Future<Either<Failure, LoginEntity>> login(LoginParams params);
}
