import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppConfig {
  AppConfig._();

  static const String _envBaseUrl = String.fromEnvironment('BASE_URL');

  static String _readEnv(String key, {String fallback = ''}) {
    if (!dotenv.isInitialized) return fallback;
    final value = dotenv.maybeGet(key)?.trim();
    return (value != null && value.isNotEmpty) ? value : fallback;
  }

  /// Auth / REST API base URL (`--dart-define=BASE_URL=...`, `.env` `BASE_URL`, or localhost).
  static String get baseUrl {
    if (_envBaseUrl.isNotEmpty) return _envBaseUrl;
    return _readEnv('BASE_URL', fallback: 'http://localhost:8080');
  }

  /// Server base URL from `.env` (`SERVER_URL`).
  static String get serverUrl => _readEnv('SERVER_URL');

  /// Standard GraphQL path from `.env` (`GRAPHQL_ENDPOINT`).
  static String get graphqlEndpoint =>
      _readEnv('GRAPHQL_ENDPOINT', fallback: '/shop-api');

  /// Admin GraphQL path from `.env` (`GRAPHQL_ADMIN_ENDPOINT`).
  static String get graphqlAdminEndpoint =>
      _readEnv('GRAPHQL_ADMIN_ENDPOINT', fallback: '/admin-api');

  /// Combined GraphQL URL (`SERVER_URL` + `GRAPHQL_ENDPOINT`).
  static String get graphqlUrl => _joinUrl(serverUrl, graphqlEndpoint);

  /// Combined admin GraphQL URL (`SERVER_URL` + `GRAPHQL_ADMIN_ENDPOINT`).
  static String get graphqlAdminUrl =>
      _joinUrl(serverUrl, graphqlAdminEndpoint);

  static String _joinUrl(String base, String path) {
    if (base.isEmpty) return path;
    final normalizedBase =
        base.endsWith('/') ? base.substring(0, base.length - 1) : base;
    final normalizedPath = path.startsWith('/') ? path : '/$path';
    return '$normalizedBase$normalizedPath';
  }
}
