import 'package:get/get.dart';
import '../../domain/usecases/register.dart';
import '../controllers/register_controller.dart';
import 'auth_dependencies.dart';

class RegisterBinding extends Bindings {
  @override
  void dependencies() {
    AuthDependencies.ensure();
    Get.lazyPut(() => Register(Get.find()));
    Get.lazyPut(() => RegisterController(Get.find()));
  }
}
