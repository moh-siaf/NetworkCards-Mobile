import 'package:dio/dio.dart';
import '../../domain/entities/auth_session.dart';

class AuthRemoteDataSource {
  AuthRemoteDataSource(this.dio);
  final Dio dio;

  Future<AuthSession> login({required String email, required String password}) async {
    final response = await dio.post('auth/login', data: {'email': email, 'password': password});
    return _session(response.data);
  }

  Future<void> register({required String name, required String email, required String phone, required String password}) async {
    await dio.post('auth/register', data: {'name': name, 'email': email, 'phone': phone, 'password': password, 'password_confirmation': password});
  }

  Future<AuthSession> verifyEmail({required String email, required String code}) async {
    final response = await dio.post('auth/verify-email', data: {'email': email, 'code': code});
    return _session(response.data);
  }

  Future<void> requestPasswordReset({required String email}) async {
    await dio.post('auth/password/forgot', data: {'email': email});
  }

  Future<void> resetPassword({required String email, required String code, required String password}) async {
    await dio.post('auth/password/reset', data: {'email': email, 'code': code, 'password': password, 'password_confirmation': password});
  }

  AuthSession _session(dynamic payload) {
    if (payload is! Map<String, dynamic> || payload['success'] != true) {
      throw const FormatException('استجابة الخادم غير صحيحة.');
    }
    final data = payload['data'] as Map<String, dynamic>;
    final user = data['user'] as Map<String, dynamic>;
    final token = data['token']?.toString();
    final id = user['id']?.toString();
    if (token == null || token.isEmpty || id == null) throw const FormatException('بيانات الجلسة غير مكتملة.');
    return AuthSession(userId: id, token: token, name: user['name']?.toString() ?? '', accountType: user['account_type']?.toString() ?? 'customer');
  }
}
