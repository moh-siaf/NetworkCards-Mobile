import '../../domain/entities/auth_session.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this.remote);
  final AuthRemoteDataSource remote;
  @override Future<AuthSession> login({required String email, required String password}) => remote.login(email: email, password: password);
  @override Future<void> register({required String name, required String email, required String phone, required String password}) => remote.register(name: name, email: email, phone: phone, password: password);
  @override Future<AuthSession> verifyEmail({required String email, required String code}) => remote.verifyEmail(email: email, code: code);
  @override Future<void> requestPasswordReset({required String email}) => remote.requestPasswordReset(email: email);
  @override Future<void> resetPassword({required String email, required String code, required String password}) => remote.resetPassword(email: email, code: code, password: password);
}
