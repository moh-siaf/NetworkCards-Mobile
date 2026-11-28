import 'package:get/get.dart';
import '../../domain/usecases/reset_password.dart';
import '../controllers/reset_password_controller.dart';
import 'auth_dependencies.dart';

class ResetPasswordBinding extends Bindings {
  @override
  void dependencies() {
    AuthDependencies.ensure();
    Get.lazyPut(() => ResetPassword(Get.find()));
    Get.lazyPut(() => ResetPasswordController(Get.find()));
  }
}
