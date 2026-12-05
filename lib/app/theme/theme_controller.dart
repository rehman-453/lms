import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeController extends GetxController {
  final SharedPreferences _preferences;

  ThemeController({
    required SharedPreferences preferences,
    required bool initialDarkMode,
  }) : _preferences = preferences {
    isDarkMode.value = initialDarkMode;
  }

  final RxBool isDarkMode = false.obs;

  Future<void> setDarkMode(bool enabled) async {
    if (isDarkMode.value == enabled) return;

    // Update reactive state.
    isDarkMode.value = enabled;

    // Change application theme.
    Get.changeThemeMode(enabled ? ThemeMode.dark : ThemeMode.light);

    // Save preference.
    try {
      await _preferences.setBool('dark_mode_enabled', enabled);
    } catch (e) {
      debugPrint('Unable to save theme preference: $e');
    }
  }

  Future<void> toggleTheme() async {
    await setDarkMode(!isDarkMode.value);
  }
}
