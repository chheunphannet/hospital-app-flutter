import 'package:hospital_app/common/network/api_client.dart';
import 'package:hospital_app/common/storage/token_storage.dart';
import 'package:hospital_app/common/utils/device_info_service.dart';
import 'package:hospital_app/features/auth/model/auth_result_model.dart';

abstract interface class AuthRepository{
  Future<AuthResultModel> register({required String email, required String password, String? phone});
  Future<AuthResultModel> login({required String email, required String password});
}

class ApiAuthRepository implements AuthRepository{
  final ApiClient _apiClient;
  final TokenStorage _tokenStorage;
  final DeviceInfoService _deviceInfoService;

  ApiAuthRepository({
    required this._apiClient,
    required this._tokenStorage,
    required this._deviceInfoService
  });

  @override
  Future<AuthResultModel> register({required String email, required String password, String? phone}) async {
    final deviceInfo = await _deviceInfoService.getDeviceInfo();
    final response = await _apiClient.post<AuthResultModel>(
      '/auth/register', 
      skipAuth: true,
      data: {
        'email': email.trim(),
        'password': password,
        if(phone != null && phone.trim().isNotEmpty) 'phone' : phone.trim(),
        'deviceInfo' : deviceInfo
      },
      parser: (data) => AuthResultModel.fromJson(Map<String, dynamic>.from(data as Map)),
    );

    await _tokenStorage.saveSession(response);
    return response;
  }

  @override
  Future<AuthResultModel> login({required String email, required String password}) async{
    final deviceInfo = await _deviceInfoService.getDeviceInfo();
    final response = await _apiClient.post<AuthResultModel>(
      '/auth/login',
      skipAuth: true,
      data: {
        'email': email.trim(),
        'password': password,
        'deviceInfo' : deviceInfo
      },
      parser: (data) => AuthResultModel.fromJson(Map<String, dynamic>.from(data as Map))
    );

    await _tokenStorage.saveSession(response);
    return response;
  }
}