import 'package:get/get.dart';
import '../../domain/usecases/request_password_reset.dart';
import '../controllers/forgot_password_controller.dart';
import 'auth_dependencies.dart';

class ForgotPasswordBinding extends Bindings {
  @override
  void dependencies() {
    AuthDependencies.ensure();
    Get.lazyPut(() => RequestPasswordReset(Get.find()));
    Get.lazyPut(() => ForgotPasswordController(Get.find()));
  }
}
