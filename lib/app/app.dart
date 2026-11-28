import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../core/di/initial_binding.dart';
import '../core/theme/app_theme.dart';
import '../core/theme/theme_service.dart';
import 'routes/app_pages.dart';

class NetworkCardsApp extends StatelessWidget {
  const NetworkCardsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Network Cards',
      debugShowCheckedModeBanner: false,
      initialBinding: InitialBinding(),
      initialRoute: AppPages.initial,
      getPages: AppPages.routes,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: Get.find<ThemeService>().themeMode,
      defaultTransition: Transition.cupertino,
    );
  }
}
