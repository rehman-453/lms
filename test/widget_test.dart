import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lms/app/app.dart';
import 'package:get_storage/get_storage.dart';

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await GetStorage.init();
  });

  testWidgets('LMS app loads successfully', (WidgetTester tester) async {
    await tester.pumpWidget(
      const LMSApp(
        initialThemeMode: ThemeMode.light,
        initialLocale: Locale('en'),
      ),
    );

    // Initial splash screen
    expect(find.text('LMS'), findsOneWidget);

    // Complete splash screen timer
    await tester.pump(const Duration(seconds: 3));

    // Allow navigation animation to complete
    await tester.pumpAndSettle();
  });
}


// import 'package:flutter/material.dart';
// import 'package:flutter_test/flutter_test.dart';
// import 'package:lms/app/app.dart';

// void main() {
//   testWidgets('LMS app loads successfully', (WidgetTester tester) async {
//     await tester.pumpWidget(const LMSApp(initialThemeMode: ThemeMode.light));

//     // Initial splash screen
//     expect(find.text('LMS'), findsOneWidget);

//     // Complete splash screen timer
//     await tester.pump(const Duration(seconds: 3));

//     // Allow navigation animation to complete
//     await tester.pumpAndSettle();
//   });
// }
