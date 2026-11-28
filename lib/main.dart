import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app/app.dart';
import 'core/theme/theme_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final preferences = await SharedPreferences.getInstance();
  Get.put<SharedPreferences>(preferences, permanent: true);
  Get.put<ThemeService>(ThemeService(preferences), permanent: true);
  runApp(const NetworkCardsApp());
}
