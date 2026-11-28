import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app/routes/app_routes.dart';
import '../../../../core/shared/widgets/app_menu_tile.dart';
import '../controllers/settings_controller.dart';
import '../widgets/settings_section.dart';

class SettingsPage extends GetView<SettingsController> {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('الإعدادات')),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            SettingsSection(title: 'الحساب', children: [
              AppMenuTile(icon: Icons.person_outline, title: controller.isAuthenticated ? 'الملف الشخصي' : 'تسجيل الدخول', subtitle: controller.isAuthenticated ? 'بيانات الحساب وكلمة المرور' : 'سجّل الدخول لإدارة حسابك', onTap: () => Get.toNamed(controller.isAuthenticated ? AppRoutes.profile : AppRoutes.login)),
              if (controller.isAuthenticated)
                AppMenuTile(icon: Icons.notifications_none, title: 'الإشعارات', onTap: () => Get.toNamed(AppRoutes.notifications)),
              if (controller.isAuthenticated && !controller.isOwner) ...[
                AppMenuTile(icon: Icons.account_balance_wallet_outlined, title: 'محفظة جوالي', subtitle: 'الرصيد وسجل عمليات الدفع', onTap: () => Get.toNamed(AppRoutes.customerWallet)),
                AppMenuTile(icon: Icons.receipt_long_outlined, title: 'طلباتي', onTap: () => Get.toNamed(AppRoutes.orders)),
              ],
              if (controller.isAuthenticated && controller.isOwner) ...[
                AppMenuTile(icon: Icons.storefront_outlined, title: 'إدارة الشبكات', onTap: () => Get.toNamed(AppRoutes.owner)),
                AppMenuTile(icon: Icons.account_balance_wallet_outlined, title: 'محفظة صاحب الشبكة', subtitle: 'الرصيد والعمليات وطلبات السحب', onTap: () => Get.toNamed(AppRoutes.wallet)),
              ],
            ]),
            SettingsSection(title: 'المظهر', children: [
              Obx(() => SwitchListTile(
                    secondary: const Icon(Icons.dark_mode_outlined),
                    title: const Text('الوضع الداكن'),
                    subtitle: const Text('تطبيق المظهر الداكن على جميع الصفحات'),
                    value: controller.themeService.isDarkMode.value,
                    onChanged: controller.themeService.toggle,
                  )),
            ]),
            SettingsSection(title: 'حول التطبيق', children: const [
              AppMenuTile(icon: Icons.info_outline, title: 'حول التطبيق', subtitle: 'Network Cards'),
            ]),
            if (controller.isAuthenticated)
              Padding(
                padding: const EdgeInsets.only(top: 22),
                child: Obx(() => OutlinedButton.icon(
                      onPressed: controller.isLoggingOut.value ? null : controller.logout,
                      icon: controller.isLoggingOut.value ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2)) : const Icon(Icons.logout),
                      label: const Text('تسجيل الخروج'),
                    )),
              ),
          ],
        ),
      );
}
