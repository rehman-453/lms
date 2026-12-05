import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app/app.dart';
import 'app/controllers/language_controller.dart';
import 'app/theme/theme_controller.dart';
import 'core/network/notification_service.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase.
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Register background handler for mobile platforms.
  if (!kIsWeb) {
    FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
  }

  // Initialize GetStorage.
  await GetStorage.init();

  // Register Language Controller
  Get.put(LanguageController(), permanent: true);

  // Register Language Controller
  Get.put(LanguageController(), permanent: true);

  // Load saved theme preference.
  final prefs = await SharedPreferences.getInstance();

  final isDarkMode = prefs.getBool('dark_mode_enabled') ?? false;

  // Register ThemeController globally.
  Get.put(
    ThemeController(preferences: prefs, initialDarkMode: isDarkMode),
    permanent: true,
  );

  // Initialize notifications on mobile platforms.
  // Web notifications require separate Firebase Web configuration.
  if (!kIsWeb) {
    // await NotificationService.initialize();
  }
  // Load saved language preference
  final storage = GetStorage();
  final savedLanguage = storage.read<String>('app_language') ?? 'en';

  final initialLocale = Locale(savedLanguage);

  // Initialize notifications
  await NotificationService.initialize();

  runApp(
    LMSApp(
      initialThemeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
      initialLocale: initialLocale,
    ),
  );
}




// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter/material.dart';
// import 'package:get_storage/get_storage.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:firebase_core/firebase_core.dart';

// import 'app/app.dart';
// import 'firebase_options.dart';
// import 'core/network/notification_service.dart';

// Future<void> main() async {
//   WidgetsFlutterBinding.ensureInitialized();

//   // Initialize Firebase
//   await Firebase.initializeApp(
//     options: DefaultFirebaseOptions.currentPlatform,
//   );

//   // Register background notification handler
//   FirebaseMessaging.onBackgroundMessage(
//     firebaseMessagingBackgroundHandler,
//   );

//   // Initialize GetStorage
//   await GetStorage.init();

//   // Load saved theme preference
//   final prefs = await SharedPreferences.getInstance();
//   final isDarkMode = prefs.getBool('dark_mode_enabled') ?? false;

//   // Initialize FCM and local notifications
//   await NotificationService.initialize();

//   runApp(
//     LMSApp(
//       initialThemeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
//     ),
//   );
// }







// // import 'package:flutter/material.dart';
// // import 'package:get_storage/get_storage.dart';
// // import 'package:shared_preferences/shared_preferences.dart';
// // import 'package:firebase_core/firebase_core.dart';

// // import 'app/app.dart';
// // import 'firebase_options.dart';

// // Future<void> main() async {
// //   WidgetsFlutterBinding.ensureInitialized();

// //   // Initialize Firebase
// //   await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

// //   // Initialize GetStorage for API token and user data
// //   await GetStorage.init();

// //   // Load saved theme preference
// //   final prefs = await SharedPreferences.getInstance();
// //   final isDarkMode = prefs.getBool('dark_mode_enabled') ?? false;

// //   runApp(
// //     LMSApp(initialThemeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light),
// //   );
// // }
