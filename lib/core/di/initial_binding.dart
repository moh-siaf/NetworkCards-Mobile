import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../network/api_client.dart';
import '../../features/auth/presentation/services/session_service.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<ApiClient>(ApiClient(), permanent: true);
    Get.put<SessionService>(
      SessionService(Get.find<SharedPreferences>(), Get.find<ApiClient>().dio),
      permanent: true,
    );
  }
}
