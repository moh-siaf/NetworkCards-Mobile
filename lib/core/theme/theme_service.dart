import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeService extends GetxService {
  ThemeService(this._preferences) {
    isDarkMode.value = _preferences.getBool('is_dark_mode') ?? false;
  }

  final SharedPreferences _preferences;
  final isDarkMode = false.obs;

  ThemeMode get themeMode => isDarkMode.value ? ThemeMode.dark : ThemeMode.light;

  Future<void> toggle(bool value) async {
    isDarkMode.value = value;
    await _preferences.setBool('is_dark_mode', value);
    Get.changeThemeMode(value ? ThemeMode.dark : ThemeMode.light);
  }
}
