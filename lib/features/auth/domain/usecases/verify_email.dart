import '../entities/auth_session.dart';
import '../repositories/auth_repository.dart';
class VerifyEmail { VerifyEmail(this.repository); final AuthRepository repository; Future<AuthSession> call({required String email, required String code}) => repository.verifyEmail(email: email, code: code); }
