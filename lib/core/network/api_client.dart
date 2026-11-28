import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../config/app_config.dart';

class ApiClient {
  static String _normalizeBaseUrl(String value) {
    final normalized = value.trim();
    return normalized.endsWith('/') ? normalized : '$normalized/';
  }

  ApiClient()
      : dio = Dio(
          BaseOptions(
            baseUrl: _normalizeBaseUrl(AppConfig.apiBaseUrl),
            connectTimeout: AppConfig.connectTimeout,
            receiveTimeout: AppConfig.receiveTimeout,
            headers: const {'Accept': 'application/json'},
          ),
        ) {
    dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        final preferences = await SharedPreferences.getInstance();
        final token = preferences.getString('auth_token');
        if (token != null && token.isNotEmpty) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        handler.next(options);
      },
    ));
  }

  final Dio dio;
}
