class ApiException implements Exception {
  final String code;
  final String message;
  final int? statusCode;

  const ApiException({
    required this.code,
    required this.message,
    this.statusCode,
  });

  factory ApiException.fromJson(
    Map<String, dynamic> json, {
    int? statusCode,
  }) {
    final errorMap = json['error'] is Map
        ? Map<String, dynamic>.from(json['error'] as Map)
        : json;

    return ApiException(
      code: (errorMap['code'] as String?) ?? 'UNKNOWN_ERROR',
      message:
          (errorMap['message'] as String?) ?? 'An unexpected error occurred',
      statusCode: statusCode ?? (json['statusCode'] as int?),
    );
  }

  /// Safely parses an API error response payload, returning `null` if [data]
  /// is not a recognized error JSON structure.
  static ApiException? tryParse(dynamic data, {int? statusCode}) {
    if (data is! Map) return null;
    final map = Map<String, dynamic>.from(data);
    if (map['error'] is! Map && map['code'] is! String) return null;
    return ApiException.fromJson(map, statusCode: statusCode);
  }

  Map<String, dynamic> toJson() {
    return {
      'error': {
        'code': code,
        'message': message,
      },
      if (statusCode != null) 'statusCode': statusCode,
    };
  }

  bool get isTokenExpired => statusCode == 401 && code == 'TOKEN_EXPIRED';
  bool get isUnauthorized => statusCode == 401;

  @override
  String toString() => 'ApiException($code, status: $statusCode): $message';
}