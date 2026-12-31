import 'package:explore_egypt/features/auth/register/domain/register/entities/register_entity.dart';

class RegisterResponseModel extends RegisterEntity {
  const RegisterResponseModel({
    required super.message,
    required super.token,
    required super.user,
  });

  factory RegisterResponseModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'] as Map<String, dynamic>? ?? {};
    final userJson =
        data['user'] as Map<String, dynamic>? ??
        json['user'] as Map<String, dynamic>? ??
        {};

    return RegisterResponseModel(
      message: json['message'] as String? ?? '',
      token:
          data['token'] as String? ??
          json['token'] as String? ??
          json['access_token'] as String? ??
          '',
      user: UserModel.fromJson(userJson),
    );
  }
}

class UserModel extends UserEntity {
  const UserModel({
    required super.id,
    required super.name,
    required super.email,
    super.avatar,
    super.role,
    super.isActive,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: _parseInt(json['id']),
      name: json['name'] as String? ?? json['full_name'] as String? ?? '',
      email: json['email'] as String? ?? '',
      avatar: json['avatar'] as String? ?? json['profile_photo'] as String?,
      role: json['role'] as String? ?? 'user',
      isActive: json['is_active'] as bool? ?? json['isActive'] as bool? ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'avatar': avatar,
      'role': role,
      'is_active': isActive,
    };
  }

  static int _parseInt(dynamic value) {
    if (value is int) return value;
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }
}
