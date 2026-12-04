import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class LanguageController extends GetxController {
  final GetStorage _storage = GetStorage();

  static const String languageKey = 'app_language';

  final RxString currentLanguage = 'en'.obs;

  @override
  void onInit() {
    super.onInit();

    currentLanguage.value =
        _storage.read<String>(languageKey) ?? 'en';
  }

  Future<void> changeLanguage(String languageCode) async {
    if (languageCode != 'en' && languageCode != 'ur') {
      return;
    }

    await _storage.write(languageKey, languageCode);

    currentLanguage.value = languageCode;

    Get.updateLocale(Locale(languageCode));
  }
}