import 'package:dartz/dartz.dart';
import 'package:explore_egypt/core/errors/failures.dart';
import 'package:explore_egypt/features/auth/login/domain/entities/login_entity.dart';
import 'package:explore_egypt/features/auth/login/domain/repositories/login_repository.dart';
import 'package:explore_egypt/features/auth/login/domain/usecases/login_usecase.dart';
import 'package:explore_egypt/features/auth/register/data/register/datasources/register_local_data_source.dart';

class LoginRepositoryImpl implements LoginRepository {
  const LoginRepositoryImpl(this._localDataSource);

  final RegisterLocalDataSource _localDataSource;

  @override
  Future<Either<Failure, LoginEntity>> login(LoginParams params) async {
    try {
      await Future<void>.delayed(const Duration(milliseconds: 700));
      final account = await _localDataSource.verifyCredentials(
        email: params.email,
        password: params.password,
      );

      if (account == null) {
        return const Left(ServerFailure('Invalid email or password.'));
      }

      final token = 'local_token_${DateTime.now().millisecondsSinceEpoch}';
      await _localDataSource.saveSession(
        LocalSession(
          token: token,
          userId: account.id,
          name: account.name,
          email: account.email,
        ),
      );

      return Right(
        LoginEntity(
          token: token,
          userId: account.id,
          name: account.name,
          email: account.email,
        ),
      );
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
