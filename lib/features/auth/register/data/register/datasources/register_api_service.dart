import 'package:explore_egypt/core/network/api_consumer.dart';
import 'package:explore_egypt/features/auth/register/data/register/datasources/register_static_response.dart';
import 'package:explore_egypt/features/auth/register/data/register/models/register_response_model.dart';

class RegisterApiService {
  RegisterApiService(this._apiConsumer);

  // Kept for DI compatibility when switching to a live backend.
  // ignore: unused_field
  final ApiConsumer _apiConsumer;

  Future<RegisterResponseModel> register({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
    required bool acceptTerms,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 900));

    final nowMs = DateTime.now().millisecondsSinceEpoch;
    final staticJson = buildRegisterStaticResponse(
      userId: nowMs % 1000000,
      name: name.trim(),
      email: email.trim(),
      token: 'local_token_$nowMs',
    );
    return RegisterResponseModel.fromJson(staticJson);
  }
}
