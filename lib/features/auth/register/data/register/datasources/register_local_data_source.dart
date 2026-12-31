import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalAccount {
  const LocalAccount({
    required this.id,
    required this.name,
    required this.email,
    required this.passwordHash,
    required this.salt,
    required this.createdAt,
  });

  final int id;
  final String name;
  final String email;
  final String passwordHash;
  final String salt;
  final String createdAt;

  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'name': name,
        'email': email,
        'passwordHash': passwordHash,
        'salt': salt,
        'createdAt': createdAt,
      };

  factory LocalAccount.fromJson(Map<String, dynamic> json) {
    return LocalAccount(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: json['name'] as String? ?? '',
      email: json['email'] as String? ?? '',
      passwordHash: json['passwordHash'] as String? ?? '',
      salt: json['salt'] as String? ?? '',
      createdAt: json['createdAt'] as String? ?? '',
    );
  }
}

class LocalSession {
  const LocalSession({
    required this.token,
    required this.userId,
    required this.name,
    required this.email,
  });

  final String token;
  final int userId;
  final String name;
  final String email;

  Map<String, dynamic> toJson() => <String, dynamic>{
        'token': token,
        'userId': userId,
        'name': name,
        'email': email,
      };

  factory LocalSession.fromJson(Map<String, dynamic> json) {
    return LocalSession(
      token: json['token'] as String? ?? '',
      userId: (json['userId'] as num?)?.toInt() ?? 0,
      name: json['name'] as String? ?? '',
      email: json['email'] as String? ?? '',
    );
  }
}

abstract class RegisterLocalDataSource {
  Future<List<LocalAccount>> getAllAccounts();
  Future<bool> isEmailRegistered(String email);
  Future<LocalAccount> saveAccount({
    required int id,
    required String name,
    required String email,
    required String password,
  });
  Future<void> saveSession(LocalSession session);
  Future<LocalSession?> getCurrentSession();
  Future<void> clearSession();
  Future<LocalAccount?> verifyCredentials({
    required String email,
    required String password,
  });
}

class RegisterLocalDataSourceImpl implements RegisterLocalDataSource {
  static const String accountsKey = 'explore_egypt_local_accounts_v1';
  static const String sessionKey = 'explore_egypt_current_session_v1';

  @override
  Future<List<LocalAccount>> getAllAccounts() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(accountsKey);
    if (raw == null || raw.isEmpty) return <LocalAccount>[];
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .whereType<Map<String, dynamic>>()
        .map(LocalAccount.fromJson)
        .toList();
  }

  @override
  Future<bool> isEmailRegistered(String email) async {
    final normalized = email.trim().toLowerCase();
    final accounts = await getAllAccounts();
    return accounts.any((a) => a.email.trim().toLowerCase() == normalized);
  }

  @override
  Future<LocalAccount> saveAccount({
    required int id,
    required String name,
    required String email,
    required String password,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final accounts = await getAllAccounts();
    final salt = _generateSalt();
    final passwordHash = _hashPassword(password, salt);

    final account = LocalAccount(
      id: id,
      name: name.trim(),
      email: email.trim(),
      passwordHash: passwordHash,
      salt: salt,
      createdAt: DateTime.now().toIso8601String(),
    );

    accounts.add(account);
    await prefs.setString(
      accountsKey,
      jsonEncode(accounts.map((a) => a.toJson()).toList()),
    );
    return account;
  }

  @override
  Future<void> saveSession(LocalSession session) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(sessionKey, jsonEncode(session.toJson()));
  }

  @override
  Future<LocalSession?> getCurrentSession() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(sessionKey);
    if (raw == null || raw.isEmpty) return null;
    try {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      final session = LocalSession.fromJson(decoded);
      if (session.token.isEmpty) return null;
      return session;
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> clearSession() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(sessionKey);
  }

  @override
  Future<LocalAccount?> verifyCredentials({
    required String email,
    required String password,
  }) async {
    final normalized = email.trim().toLowerCase();
    final accounts = await getAllAccounts();
    for (final account in accounts) {
      if (account.email.trim().toLowerCase() == normalized) {
        final candidateHash = _hashPassword(password, account.salt);
        if (candidateHash == account.passwordHash) {
          return account;
        }
        return null;
      }
    }
    return null;
  }

  String _generateSalt() {
    final random = Random.secure();
    final bytes = List<int>.generate(16, (_) => random.nextInt(256));
    return base64Url.encode(bytes);
  }

  String _hashPassword(String password, String salt) {
    final bytes = utf8.encode('$salt:$password');
    return sha256.convert(bytes).toString();
  }
}
