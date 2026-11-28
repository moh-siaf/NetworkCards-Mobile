import 'package:shared_preferences/shared_preferences.dart';
import 'package:dio/dio.dart';

class SessionService {
  SessionService(this.preferences, this.dio);
  final SharedPreferences preferences;
  final Dio dio;

  String? get token => preferences.getString('auth_token');
  String? get userId => preferences.getString('auth_user_id');
  String? get accountType => preferences.getString('auth_account_type');
  String? get userName => preferences.getString('auth_user_name');
  bool get isAuthenticated => token != null && token!.isNotEmpty;

  Future<void> save({required String token, required String userId, required String name, required String accountType}) async {
    await preferences.setString('auth_token', token);
    await preferences.setString('auth_user_id', userId);
    await preferences.setString('auth_user_name', name);
    await preferences.setString('auth_account_type', accountType);
  }

  Future<void> updateUserName(String name) async {
    await preferences.setString('auth_user_name', name);
  }

  Future<void> logout() async {
    try {
      if (isAuthenticated) await dio.post('auth/logout');
    } finally {
      await clear();
    }
  }

  Future<void> clear() async {
    await preferences.remove('auth_token');
    await preferences.remove('auth_user_id');
    await preferences.remove('auth_user_name');
    await preferences.remove('auth_account_type');
  }
}
