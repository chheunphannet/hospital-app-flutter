// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'dart:async' as _i687;

import 'package:device_info_plus/device_info_plus.dart' as _i833;
import 'package:dio/dio.dart' as _i361;
import 'package:ferry/ferry.dart' as _i25;
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:hospital_app/common/di/register_module.dart' as _i246;
import 'package:hospital_app/common/network/api_client.dart' as _i905;
import 'package:hospital_app/common/storage/token_storage.dart' as _i525;
import 'package:hospital_app/common/utils/device_info_service.dart' as _i834;
import 'package:hospital_app/features/auth/bloc/auth_bloc.dart' as _i581;
import 'package:hospital_app/features/auth/data/datasources/capsule_remote_data_source.dart'
    as _i162;
import 'package:hospital_app/features/auth/data/repositories/auth_repository.dart'
    as _i633;
import 'package:hospital_app/features/auth/data/repositories/capsule_repository.dart'
    as _i912;
import 'package:hospital_app/features/auth/data/repositories/user_graphql_repository.dart'
    as _i709;
import 'package:hospital_app/features/auth/presentation/cubit/capsule_cubit.dart'
    as _i534;
import 'package:hospital_app/features/auth/presentation/cubit/user_graphql_cubit.dart'
    as _i262;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    gh.lazySingleton<_i25.Client>(() => registerModule.client);
    gh.lazySingleton<_i558.FlutterSecureStorage>(
      () => registerModule.secureStorage,
    );
    gh.lazySingleton<_i833.DeviceInfoPlugin>(
      () => registerModule.deviceInfoPlugin,
    );
    gh.lazySingleton<_i525.TokenStorage>(
      () => _i525.TokenStorage(gh<_i558.FlutterSecureStorage>()),
    );
    gh.lazySingleton<_i709.UserGraphqlRepository>(
      () => _i709.UserGraphqlRepositoryImpl(gh<_i25.Client>()),
    );
    gh.lazySingleton<_i162.CapsuleRemoteDataSource>(
      () => _i162.CapsuleRemoteDataSource(gh<_i25.Client>()),
    );
    gh.lazySingleton<_i687.StreamController<void>>(
      () => registerModule.sessionExpiredController,
      instanceName: 'sessionExpiredController',
    );
    gh.lazySingleton<_i834.DeviceInfoService>(
      () => _i834.DeviceInfoService(gh<_i833.DeviceInfoPlugin>()),
    );
    gh.lazySingleton<_i361.Dio>(
      () => registerModule.dio(
        gh<_i525.TokenStorage>(),
        gh<_i834.DeviceInfoService>(),
        gh<_i687.StreamController<void>>(
          instanceName: 'sessionExpiredController',
        ),
      ),
    );
    gh.lazySingleton<_i912.CapsuleRepository>(
      () => _i912.CapsuleRepositoryImpl(gh<_i162.CapsuleRemoteDataSource>()),
    );
    gh.factory<_i262.CreateUserCubit>(
      () => _i262.CreateUserCubit(gh<_i709.UserGraphqlRepository>()),
    );
    gh.factory<_i534.CapsuleCubit>(
      () => _i534.CapsuleCubit(gh<_i912.CapsuleRepository>()),
    );
    gh.lazySingleton<_i905.ApiClient>(() => _i905.ApiClient(gh<_i361.Dio>()));
    gh.lazySingleton<_i633.AuthRepository>(
      () => _i633.ApiAuthRepository(
        apiClient: gh<_i905.ApiClient>(),
        tokenStorage: gh<_i525.TokenStorage>(),
        deviceInfoService: gh<_i834.DeviceInfoService>(),
      ),
    );
    gh.singleton<_i581.AuthBloc>(
      () => _i581.AuthBloc(
        gh<_i633.AuthRepository>(),
        gh<_i687.StreamController<void>>(
          instanceName: 'sessionExpiredController',
        ),
      ),
    );
    return this;
  }
}

class _$RegisterModule extends _i246.RegisterModule {}
