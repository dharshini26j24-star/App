import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:licensia/app.dart';
import 'package:licensia/providers/learning_provider.dart';
import 'package:licensia/providers/quiz_provider.dart';
import 'package:licensia/providers/theme_provider.dart';
import 'package:licensia/services/content_service.dart';
import 'package:licensia/services/storage_service.dart';
import 'package:licensia/utilities/license_chooser_helper.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('LicenseChooserHelper recommends accurate CC licenses and TASL credit', () {
    const content = ContentService();
    final licenses = content.getLicenses();

    final cc0 = LicenseChooserHelper.recommendLicense(
      allLicenses: licenses,
      requireAttribution: false,
      allowCommercial: true,
      allowDerivatives: true,
      requireShareAlike: false,
    );
    expect(cc0.id, 'cc0');

    final ccByNcSa = LicenseChooserHelper.recommendLicense(
      allLicenses: licenses,
      requireAttribution: true,
      allowCommercial: false,
      allowDerivatives: true,
      requireShareAlike: true,
    );
    expect(ccByNcSa.id, 'cc-by-nc-sa');

    final credit = LicenseChooserHelper.buildAttribution(
      title: 'Civic Handbook',
      author: 'A. Creator',
      sourceUrl: 'https://example.org/handbook',
      license: ccByNcSa,
    );
    expect(credit, contains('Civic Handbook'));
    expect(credit, contains('A. Creator'));
    expect(credit, contains('CC BY-NC-SA'));
  });

  testWidgets('LICENSIA renders dashboard and navigates across tabs', (tester) async {
    final storage = StorageService();
    await storage.init();
    const content = ContentService();

    final themeProvider = ThemeProvider(storage);
    final learningProvider = LearningProvider(content, storage);
    await themeProvider.load();
    await learningProvider.load();

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: themeProvider),
          ChangeNotifierProvider.value(value: learningProvider),
          ChangeNotifierProvider(create: (_) => QuizProvider(content)),
        ],
        child: const LicensiaApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('LICENSIA'), findsOneWidget);
    expect(find.text('Your Legal Literacy Progress'), findsOneWidget);

    // Navigate to Learn tab
    await tester.tap(find.text('Learn'));
    await tester.pumpAndSettle();
    expect(find.text('Legal Awareness Library'), findsOneWidget);

    // Navigate to CC Licenses tab
    await tester.tap(find.text('CC Licenses'));
    await tester.pumpAndSettle();
    expect(find.text('All CC Licenses'), findsOneWidget);
    expect(find.text('CC BY'), findsOneWidget);

    // Navigate to Quiz tab
    await tester.tap(find.text('Quiz'));
    await tester.pumpAndSettle();
    expect(find.text('Legal & Creative Commons Quiz'), findsOneWidget);

    // Toggle theme icon button works without error
    await tester.tap(find.byIcon(Icons.dark_mode_outlined));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.light_mode_outlined), findsOneWidget);
  });

  testWidgets('LICENSIA adapts navigation across mobile and desktop viewports',
      (tester) async {
    final storage = StorageService();
    await storage.init();
    const content = ContentService();

    final themeProvider = ThemeProvider(storage);
    final learningProvider = LearningProvider(content, storage);
    await themeProvider.load();
    await learningProvider.load();

    Widget buildApp() => MultiProvider(
          providers: [
            ChangeNotifierProvider.value(value: themeProvider),
            ChangeNotifierProvider.value(value: learningProvider),
            ChangeNotifierProvider(create: (_) => QuizProvider(content)),
          ],
          child: const LicensiaApp(),
        );

    // Mobile viewport -> bottom NavigationBar
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(buildApp());
    await tester.pumpAndSettle();
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byType(NavigationRail), findsNothing);

    // Desktop viewport -> extended NavigationRail
    tester.view.physicalSize = const Size(1280, 800);
    await tester.pumpWidget(buildApp());
    await tester.pumpAndSettle();
    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
  });
}
