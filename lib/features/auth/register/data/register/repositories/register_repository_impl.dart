import 'package:dartz/dartz.dart';
import 'package:explore_egypt/core/errors/exceptions.dart';
import 'package:explore_egypt/core/errors/failures.dart';
import 'package:explore_egypt/features/auth/register/data/register/datasources/register_api_service.dart';
import 'package:explore_egypt/features/auth/register/data/register/datasources/register_local_data_source.dart';
import 'package:explore_egypt/features/auth/register/domain/register/entities/register_entity.dart';
import 'package:explore_egypt/features/auth/register/domain/register/repositories/register_repository.dart';
import 'package:explore_egypt/features/auth/register/domain/register/usecases/register_usecase.dart';

class RegisterRepositoryImpl implements RegisterRepository {
  RegisterRepositoryImpl(this._apiService, this._localDataSource);

  final RegisterApiService _apiService;
  final RegisterLocalDataSource _localDataSource;

  @override
  Future<Either<Failure, RegisterEntity>> register(
    RegisterParams params,
  ) async {
    try {
      final alreadyExists =
          await _localDataSource.isEmailRegistered(params.email);
      if (alreadyExists) {
        return const Left(ServerFailure('This email is already registered.'));
      }

      final response = await _apiService.register(
        name: params.name,
        email: params.email,
        password: params.password,
        passwordConfirmation: params.passwordConfirmation,
        acceptTerms: params.acceptTerms,
      );

      await _localDataSource.saveAccount(
        id: response.user.id,
        name: params.name,
        email: params.email,
        password: params.password,
      );

      return Right(response);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
