import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hospital_app/features/auth/data/model/auth_result_model.dart';
import 'package:hospital_app/features/auth/data/model/user.dart';

class TokenStorage {
    TokenStorage({FlutterSecureStorage? storage})
      : _storage = storage ?? const FlutterSecureStorage();

    final FlutterSecureStorage _storage;

    static const _accessTokenKey = 'access_token';
    static const _refreshTokenKey = 'refresh_token';
    static const _userKey = 'user';
  
  Future<void> saveSession(AuthResultModel result) async{
    await Future.wait([
      _storage.write(key: _accessTokenKey, value: result.accessToken),
      _storage.write(key: _refreshTokenKey, value: result.refreshToken),
      _storage.write(key: _userKey, value: jsonEncode(result.user.toJson()))
    ]);
  }

  Future<String?> getAccessToken() => _storage.read(key: _accessTokenKey);

  Future<String?> getRefreshToken() => _storage.read(key: _refreshTokenKey);

  /// Updates only the cached UserModel (useful after PATCH /users/profile)
  Future<void> saveUser(User user) async {
    await _storage.write(key: _userKey, value: jsonEncode(user.toJson()));
  }

  Future<User?> getCachedUser() async {
    final raw = await _storage.read(key: _userKey);
    if (raw == null || raw.isEmpty) return null;

    try {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      return User.fromJson(decoded);
    } catch (_) {
      return null;
    }
  }

  Future<bool> hasSession() async {
    final refreshToken = await getRefreshToken();
    return refreshToken != null && refreshToken.isNotEmpty;
  }

  Future<void> clearSession() async {
    await Future.wait([
      _storage.delete(key: _accessTokenKey),
      _storage.delete(key: _refreshTokenKey),
      _storage.delete(key: _userKey),
    ]);
  }
}