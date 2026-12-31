import 'package:dio/dio.dart';
import 'package:explore_egypt/core/network/api_consumer.dart';
import 'package:explore_egypt/core/network/dio_consumer.dart';
import 'package:explore_egypt/features/auth/login/data/repositories/login_repository_impl.dart';
import 'package:explore_egypt/features/auth/login/domain/repositories/login_repository.dart';
import 'package:explore_egypt/features/auth/login/domain/usecases/login_usecase.dart';
import 'package:explore_egypt/features/auth/login/presentation/login_cubit/login_cubit.dart';
import 'package:explore_egypt/features/auth/register/data/register/datasources/register_api_service.dart';
import 'package:explore_egypt/features/auth/register/data/register/datasources/register_local_data_source.dart';
import 'package:explore_egypt/features/auth/register/data/register/repositories/register_repository_impl.dart';
import 'package:explore_egypt/features/auth/register/domain/register/repositories/register_repository.dart';
import 'package:explore_egypt/features/auth/register/domain/register/usecases/register_usecase.dart';
import 'package:explore_egypt/features/auth/register/presentation/register_cubit/register_cubit.dart';
import 'package:get_it/get_it.dart';

final GetIt sl = GetIt.instance;

void setupServiceLocator() {
  if (!sl.isRegistered<Dio>()) {
    sl.registerLazySingleton<Dio>(() => Dio());
  }
  if (!sl.isRegistered<ApiConsumer>()) {
    sl.registerLazySingleton<ApiConsumer>(() => DioConsumer(dio: sl<Dio>()));
  }
  if (!sl.isRegistered<RegisterApiService>()) {
    sl.registerLazySingleton<RegisterApiService>(
      () => RegisterApiService(sl<ApiConsumer>()),
    );
  }
  if (!sl.isRegistered<RegisterLocalDataSource>()) {
    sl.registerLazySingleton<RegisterLocalDataSource>(
      () => RegisterLocalDataSourceImpl(),
    );
  }
  if (!sl.isRegistered<RegisterRepository>()) {
    sl.registerLazySingleton<RegisterRepository>(
      () => RegisterRepositoryImpl(
        sl<RegisterApiService>(),
        sl<RegisterLocalDataSource>(),
      ),
    );
  }
  if (!sl.isRegistered<RegisterUseCase>()) {
    sl.registerLazySingleton<RegisterUseCase>(
      () => RegisterUseCase(sl<RegisterRepository>()),
    );
  }
  if (!sl.isRegistered<RegisterCubit>()) {
    sl.registerFactory<RegisterCubit>(
      () => RegisterCubit(sl<RegisterUseCase>()),
    );
  }
  if (!sl.isRegistered<LoginRepository>()) {
    sl.registerLazySingleton<LoginRepository>(
      () => LoginRepositoryImpl(sl<RegisterLocalDataSource>()),
    );
  }
  if (!sl.isRegistered<LoginUseCase>()) {
    sl.registerLazySingleton<LoginUseCase>(
      () => LoginUseCase(sl<LoginRepository>()),
    );
  }
  if (!sl.isRegistered<LoginCubit>()) {
    sl.registerFactory<LoginCubit>(() => LoginCubit(sl<LoginUseCase>()));
  }
}
