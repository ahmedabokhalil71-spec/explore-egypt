class RegisterEntity {
  final String message;
  final String token;
  final UserEntity user;

  const RegisterEntity({
    required this.message,
    required this.token,
    required this.user,
  });
}

class UserEntity {
  final int id;
  final String name;
  final String email;
  final String? avatar;
  final String role;
  final bool isActive;

  const UserEntity({
    required this.id,
    required this.name,
    required this.email,
    this.avatar,
    this.role = 'user',
    this.isActive = true,
  });

  UserEntity copyWith({
    int? id,
    String? name,
    String? email,
    String? avatar,
    String? role,
    bool? isActive,
  }) {
    return UserEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      avatar: avatar ?? this.avatar,
      role: role ?? this.role,
      isActive: isActive ?? this.isActive,
    );
  }
}
