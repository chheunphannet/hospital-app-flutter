import 'dart:async';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:dio/dio.dart';
import 'package:ferry/ferry.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hospital_app/common/network/app_config.dart';
import 'package:hospital_app/common/network/auth_interceptor.dart';
import 'package:hospital_app/common/network/graph_ql_client.dart';
import 'package:hospital_app/common/storage/token_storage.dart';
import 'package:hospital_app/common/utils/device_info_service.dart';
import 'package:injectable/injectable.dart';

@module
abstract class RegisterModule {
  @lazySingleton
  Client get client => GraphQlClient.instant;

  @lazySingleton
  FlutterSecureStorage get secureStorage => const FlutterSecureStorage();

  @lazySingleton
  DeviceInfoPlugin get deviceInfoPlugin => DeviceInfoPlugin();

  @lazySingleton
  Dio dio(
    TokenStorage tokenStorage,
    DeviceInfoService deviceInfoService,
    @Named('sessionExpiredController')
    StreamController<void> sessionExpiredController,
  ) {
    final dio = Dio(
      BaseOptions(
        baseUrl: AppConfig.baseUrl,
        connectTimeout: const Duration(seconds: 10),
        sendTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 15),
        headers: const {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );
    dio.interceptors.add(
      AuthInterceptor(
        tokenStorage: tokenStorage,
        baseUrl: AppConfig.baseUrl,
        deviceInfoService: deviceInfoService,
        onSessionExpired: () => sessionExpiredController.add(null)
      ),
    );
    return dio;
  }

  @Named('sessionExpiredController')
  @lazySingleton
  StreamController<void> get sessionExpiredController =>
      StreamController<void>.broadcast();
}

