import '../repositories/auth_repository.dart';
class ResetPassword { ResetPassword(this.repository); final AuthRepository repository; Future<void> call({required String email, required String code, required String password}) => repository.resetPassword(email: email, code: code, password: password); }
