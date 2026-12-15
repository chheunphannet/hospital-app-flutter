import 'package:hospital_app/common/network/api_client.dart';
import 'package:hospital_app/common/network/api_exception.dart';
import 'package:hospital_app/common/storage/token_storage.dart';
import 'package:hospital_app/common/utils/device_info_service.dart';
import 'package:hospital_app/features/auth/data/model/auth_result_model.dart';
import 'package:hospital_app/features/auth/data/model/user.dart';
import 'package:injectable/injectable.dart';

abstract interface class AuthRepository {
  Future<AuthResultModel> register({
    required String email,
    required String password,
    String? phone,
  });
  Future<AuthResultModel> login({
    required String email,
    required String password,
  });
  Future<void> logout();
  Future<User?> restoreSession();
}

@LazySingleton(as: AuthRepository)
class ApiAuthRepository implements AuthRepository {
  final ApiClient _apiClient;
  final TokenStorage _tokenStorage;
  final DeviceInfoService _deviceInfoService;

  ApiAuthRepository({
    required this._apiClient,
    required this._tokenStorage,
    required this._deviceInfoService,
  });

  @override
  Future<AuthResultModel> register({
    required String email,
    required String password,
    String? phone,
  }) async {
    final deviceInfo = await _deviceInfoService.getDeviceInfo();
    final response = await _apiClient.post<AuthResultModel>(
      '/auth/register',
      skipAuth: true,
      data: {
        'email': email.trim(),
        'password': password,
        if (phone != null && phone.trim().isNotEmpty) 'phone': phone.trim(),
        'deviceInfo': deviceInfo,
      },
      parser: (data) =>
          AuthResultModel.fromJson(Map<String, dynamic>.from(data as Map)),
    );

    await _tokenStorage.saveSession(response);
    return response;
  }

  @override
  Future<AuthResultModel> login({
    required String email,
    required String password,
  }) async {
    final deviceInfo = await _deviceInfoService.getDeviceInfo();
    final response = await _apiClient.post<AuthResultModel>(
      '/auth/login',
      skipAuth: true,
      data: {
        'email': email.trim(),
        'password': password,
        'deviceInfo': deviceInfo,
      },
      parser: (data) =>
          AuthResultModel.fromJson(Map<String, dynamic>.from(data as Map)),
    );

    await _tokenStorage.saveSession(response);
    return response;
  }

  @override
  Future<void> logout() async {
    final refreshToken = await _tokenStorage.getRefreshToken();

    try {
      if (refreshToken != null && refreshToken.isNotEmpty) {
        await _apiClient.post(
          '/auth/logout',
          skipAuth: true,
          data: {'refreshToken': refreshToken},
          parser: (_) {},
        );
      }
    } catch (_) {
    } finally {
      await _tokenStorage.clearSession();
    }
  }

  @override
  Future<User?> restoreSession() async {
    if (!await _tokenStorage.hasSession()) {
      return null;
    }
    try {
      final userModel = await _apiClient.get(
        '/users/profile',
        skipAuth: false,
        parser: (user) => User.fromJson(Map<String, dynamic>.from(user as Map)),
      );

      await _tokenStorage.saveUser(userModel);
      return userModel;
    } on ApiException catch (e) {
      if (e.code == 'CONNECTION_ERROR' || e.code == 'TIMEOUT') {
        //for offline or timeout get old user cache
        return _tokenStorage.getCachedUser();
      }

      if (e.isUnauthorized) {
        await _tokenStorage.clearSession();
      }
    }
    return null;
  }
}
