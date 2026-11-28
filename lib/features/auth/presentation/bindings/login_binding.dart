import 'package:get/get.dart';
import '../../domain/usecases/login.dart';
import '../controllers/login_controller.dart';
import '../services/session_service.dart';
import 'auth_dependencies.dart';

class LoginBinding extends Bindings {
  @override
  void dependencies() {
    AuthDependencies.ensure();
    Get.lazyPut(() => Login(Get.find()));
    Get.lazyPut(() => LoginController(Get.find(), Get.find<SessionService>()));
  }
}
