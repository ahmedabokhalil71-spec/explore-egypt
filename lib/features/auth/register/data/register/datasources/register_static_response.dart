Map<String, dynamic> buildRegisterStaticResponse({
  required int userId,
  required String name,
  required String email,
  required String token,
}) {
  return <String, dynamic>{
    'message': 'Account created successfully',
    'data': <String, dynamic>{
      'token': token,
      'user': <String, dynamic>{
        'id': userId,
        'name': name,
        'email': email,
        'avatar': null,
        'role': 'user',
        'is_active': true,
      },
    },
  };
}
