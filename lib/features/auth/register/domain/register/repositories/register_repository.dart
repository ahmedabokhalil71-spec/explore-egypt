import 'package:dartz/dartz.dart';
import 'package:explore_egypt/core/errors/failures.dart';

import '../entities/register_entity.dart';
import '../usecases/register_usecase.dart';

abstract class RegisterRepository {
  Future<Either<Failure, RegisterEntity>> register(RegisterParams params);
}
