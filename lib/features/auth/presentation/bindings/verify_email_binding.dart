import 'package:get/get.dart';
import '../../domain/usecases/verify_email.dart';
import '../controllers/verify_email_controller.dart';
import '../services/session_service.dart';
import 'auth_dependencies.dart';

class VerifyEmailBinding extends Bindings {
  @override
  void dependencies() {
    AuthDependencies.ensure();
    Get.lazyPut(() => VerifyEmail(Get.find()));
    Get.lazyPut(() => VerifyEmailController(Get.find(), Get.find<SessionService>()));
  }
}
