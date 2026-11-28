import '../entities/auth_session.dart';

abstract class AuthRepository {
  Future<AuthSession> login({required String email, required String password});
  Future<void> register({required String name, required String email, required String phone, required String password});
  Future<AuthSession> verifyEmail({required String email, required String code});
  Future<void> requestPasswordReset({required String email});
  Future<void> resetPassword({required String email, required String code, required String password});
}
