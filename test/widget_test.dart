import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:myapp/main.dart';
import 'package:myapp/providers/app_provider.dart';
import 'package:myapp/providers/locale_provider.dart';
import 'package:myapp/providers/theme_provider.dart';

void main() {
  // Set up a mock for SharedPreferences before the tests run.
  setUp(() async {
    SharedPreferences.setMockInitialValues({
      'locale': 'en', // Mock a default locale
    });
  });

  testWidgets('Generator screen smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => ThemeProvider()),
          // The LocaleProvider will now use the mocked SharedPreferences
          ChangeNotifierProvider(create: (_) => LocaleProvider()),
          ChangeNotifierProvider(create: (_) => AppProvider()),
        ],
        child: const MyApp(showOnboarding: false),
      ),
    );

    // pumpAndSettle will wait for all animations and async tasks to complete.
    await tester.pumpAndSettle();

    // Verify that the main screen is rendered and contains key widgets
    // after localization has loaded.
    expect(find.text('Phone Number Generator'), findsOneWidget);
    expect(find.text('Generate Numbers'), findsOneWidget);
    expect(find.text('Results'), findsOneWidget);
  });
}
