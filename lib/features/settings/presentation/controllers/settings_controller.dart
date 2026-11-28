import 'package:get/get.dart';
import '../../../../app/routes/app_routes.dart';
import '../../../../core/theme/theme_service.dart';
import '../../../auth/presentation/services/session_service.dart';

class SettingsController extends GetxController {
  SettingsController(this.session, this.themeService);

  final SessionService session;
  final ThemeService themeService;
  final isLoggingOut = false.obs;

  bool get isOwner => session.accountType == 'owner';
  bool get isAuthenticated => session.isAuthenticated;

  Future<void> logout() async {
    if (isLoggingOut.value) return;
    isLoggingOut.value = true;
    try {
      await session.logout();
      Get.offAllNamed(AppRoutes.home);
      Get.snackbar('تم تسجيل الخروج', 'يمكنك تصفح الشبكات دون تسجيل الدخول.');
    } catch (_) {
      Get.snackbar('تعذر تسجيل الخروج', 'تحقق من الاتصال ثم حاول مرة أخرى.');
    } finally {
      isLoggingOut.value = false;
    }
  }
}
