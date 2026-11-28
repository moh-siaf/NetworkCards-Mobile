import '../repositories/auth_repository.dart';
class RequestPasswordReset { RequestPasswordReset(this.repository); final AuthRepository repository; Future<void> call({required String email}) => repository.requestPasswordReset(email: email); }
