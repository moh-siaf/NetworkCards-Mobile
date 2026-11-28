import 'package:get/get.dart';
import '../../../../core/theme/theme_service.dart';
import '../../../auth/presentation/services/session_service.dart';
import '../controllers/settings_controller.dart';

class SettingsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SettingsController(Get.find<SessionService>(), Get.find<ThemeService>()));
  }
}
