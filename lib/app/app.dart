

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';

import '../generated/l10n/app_localizations.dart';

import 'routes/app_pages.dart';
import 'routes/app_routes.dart';
import 'theme/app_theme.dart';

class LMSApp extends StatelessWidget {
  final ThemeMode initialThemeMode;
  final Locale initialLocale;

  const LMSApp({
    super.key,
    required this.initialThemeMode,
    required this.initialLocale,
  });

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'LMS',

      // Localization
      locale: initialLocale,

      supportedLocales: const [
        Locale('en'),
        Locale('ur'),
      ],

      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      // Existing themes
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: initialThemeMode,

      // Existing navigation
      initialRoute: AppRoutes.splash,
      getPages: AppPages.pages,

      defaultTransition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 300),
    );
  }
}



// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// import 'routes/app_pages.dart';
// import 'routes/app_routes.dart';
// import 'theme/app_theme.dart';

// class LMSApp extends StatelessWidget {
//   final ThemeMode initialThemeMode;

//   const LMSApp({super.key, required this.initialThemeMode});

//   @override
//   Widget build(BuildContext context) {
//     return GetMaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: 'LMS',
//       theme: AppTheme.lightTheme,
//       darkTheme: AppTheme.darkTheme,
//       themeMode: initialThemeMode,
//       initialRoute: AppRoutes.splash,
//       getPages: AppPages.pages,
//       defaultTransition: Transition.fadeIn,
//       transitionDuration: const Duration(milliseconds: 300),
//     );
//   }
// }
