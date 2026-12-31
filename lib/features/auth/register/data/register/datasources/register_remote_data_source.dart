import '../models/register_response_model.dart';
import 'register_api_service.dart';

abstract class RegisterRemoteDataSource {
  Future<RegisterResponseModel> register({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
    required bool acceptTerms,
  });
}

class RegisterRemoteDataSourceImpl implements RegisterRemoteDataSource {
  final RegisterApiService _apiService;

  RegisterRemoteDataSourceImpl(this._apiService);

  @override
  Future<RegisterResponseModel> register({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
    required bool acceptTerms,
  }) {
    return _apiService.register(
      name: name,
      email: email,
      password: password,
      passwordConfirmation: passwordConfirmation,
      acceptTerms: acceptTerms,
    );
  }
}
