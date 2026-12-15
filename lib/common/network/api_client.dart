import 'package:dio/dio.dart';
import 'package:hospital_app/common/network/api_exception.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class ApiClient {
  final Dio _dio;
  ApiClient(this._dio);

  Future<T> get<T>(
    String path, {
      Map<String, dynamic>? queryParameters,
      bool skipAuth = false,
      required T Function(dynamic data) parser,
    }
  ) async{
    try{
      final response = await _dio.get(
        path,
        queryParameters: queryParameters,
        options: Options(extra: {'skipAuth': skipAuth}) //Internal extra option attch with url
      ); 
        return parser(response.data);
    } on DioException catch (e){
      throw _mapDioException(e);
    }
  }

  Future<T> post<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    bool skipAuth = false,
    required T Function(dynamic data) parser,
  }) async {
    try {
      final response = await _dio.post(
        path,
        data: data,
        queryParameters: queryParameters,
        options: Options(extra: {'skipAuth': skipAuth}),
      );
      return parser(response.data);
    } on DioException catch (e) {
      throw _mapDioException(e);
    }
  }

  ApiException _mapDioException(DioException e) {
    final statusCode = e.response?.statusCode;
    final apiError = ApiException.tryParse(
      e.response?.data,
      statusCode: statusCode,
    );
    if (apiError != null) return apiError;

    return switch (e.type) {
      DioExceptionType.connectionTimeout ||
      DioExceptionType.sendTimeout ||
      DioExceptionType.receiveTimeout => const ApiException(
        code: 'TIMEOUT',
        message: 'Connection timed out. Please try again.',
      ),
      DioExceptionType.connectionError => const ApiException(
        code: 'CONNECTION_ERROR',
        message: 'Cannot reach server. Make sure Dart Frog is running.',
      ),
      DioExceptionType.cancel => const ApiException(
        code: 'REQUEST_CANCELLED',
        message: 'Request was cancelled.',
      ),
      _ => ApiException(
        code: 'HTTP_${statusCode ?? 0}',
        message: e.message ?? 'Unexpected network error',
        statusCode: statusCode,
      ),
    };
  }
  
}