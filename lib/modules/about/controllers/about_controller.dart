import 'package:get/get.dart';

class AboutController extends GetxController {
  final String appName = 'LMS';
  final String appVersion = '1.0.0';
  final String instituteName = 'ABC Academy';

  void openPrivacyPolicy() {
    Get.toNamed('/privacy-policy');
  }

  void openTermsConditions() {
    Get.toNamed('/terms-conditions');
  }
}
