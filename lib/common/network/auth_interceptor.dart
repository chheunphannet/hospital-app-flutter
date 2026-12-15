import 'package:dio/dio.dart';
import 'package:hospital_app/common/network/api_exception.dart';
import 'package:hospital_app/common/storage/token_storage.dart';
import 'package:hospital_app/common/utils/device_info_service.dart';
import 'package:hospital_app/features/auth/data/model/auth_result_model.dart';
import 'package:material_ui/material_ui.dart';

class AuthInterceptor extends QueuedInterceptor{
  final TokenStorage _tokenStorage;
  final Dio _refreshDio;
  final VoidCallback? onSessionExpired;
  final DeviceInfoService? _deviceInfoService;

  AuthInterceptor({
    required this._tokenStorage,
    required String baseUrl,
    this.onSessionExpired,
    this._deviceInfoService
  }) : _refreshDio = Dio(
    BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 15),
      headers: const{
        'Content-Type' : 'application/json',
        'Accept' : 'application/json'
      }
    )
  );

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async{
    if(options.extra['skipAuth'] != true){
      final accessToken = await _tokenStorage.getAccessToken();
      if(accessToken != null && accessToken.isNotEmpty){
        options.headers['Authorization'] = 'Bearer $accessToken';
      }
    }
    handler.next(options); //release the requset to api
  }
  

  @override //on error if the request error this method will intercep if expired it will do call auth refresh
  void onError(DioException err, ErrorInterceptorHandler handler) async{ 
    
    final apiError = ApiException.tryParse(
      err.response?.data,
      statusCode: err.response?.statusCode,
    );

    final alreadyRetried = err.requestOptions.extra['_retried'] == true; //check if is already retired
    final isRefreshRoute = err.requestOptions.path.contains('/auth/refresh'); //check that call path that trig this onError

    if(apiError != null && apiError.isTokenExpired && !alreadyRetried && !isRefreshRoute){
      final refreshToken = await _tokenStorage.getRefreshToken();

      if(refreshToken == null || refreshToken.isEmpty){
        await _forceLogout();
        return handler.next(err);
      }
    try{
      final deviceInfo = await _deviceInfoService?.getDeviceInfo();
      final refreshResponse = await _refreshDio.post(
        '/auth/refresh',
        data: {
          'refreshToken': refreshToken,
          if(deviceInfo != null && deviceInfo.isNotEmpty)'deviceInfo': deviceInfo
        }
      );

      final newSession = AuthResultModel.fromJson(
          refreshResponse.data as Map<String, dynamic>,
        );
      
      ///Atomically save rotated accessToken + refreshToken before retrying
      await _tokenStorage.saveSession(newSession);

      final retryOptions = err.requestOptions;
      retryOptions.headers['Authorization'] = 'Bearer ${newSession.accessToken}';
      retryOptions.extra['_retried'] = true;

      final retryResponse = await _refreshDio.fetch(retryOptions);
      return handler.resolve(retryResponse);
      } on DioException {
        await _forceLogout();
        return handler.next(err);
      }
    }
    handler.next(err);
  }

  Future<void> _forceLogout() async{
    await _tokenStorage.clearSession();
    onSessionExpired?.call(); //when sesseion expired call back
  }
}

// 1. App calls dio.get('/orders')
// 2. Server returns 401 (token expired)
// 3. onError runs → refresh token → get new access token
// 4. Line 1: resend /orders with the new token
// 5. Line 2: hand that successful response back to the app
// 6. App receives data normally; the user notices nothing