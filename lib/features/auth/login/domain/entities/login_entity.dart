import 'package:equatable/equatable.dart';

class LoginEntity extends Equatable {
  const LoginEntity({
    required this.token,
    required this.userId,
    required this.name,
    required this.email,
  });

  final String token;
  final int userId;
  final String name;
  final String email;

  @override
  List<Object?> get props => [token, userId, name, email];
}
