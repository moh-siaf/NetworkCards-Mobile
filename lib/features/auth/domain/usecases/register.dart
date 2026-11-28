import '../repositories/auth_repository.dart';
class Register { Register(this.repository); final AuthRepository repository; Future<void> call({required String name, required String email, required String phone, required String password}) => repository.register(name: name, email: email, phone: phone, password: password); }
