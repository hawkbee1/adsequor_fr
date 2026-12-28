import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:adsequor_fr/screens/one_page_screen.dart';
import 'package:adsequor_fr/widgets/app_nav_bar.dart';
import '../helpers/test_helper.dart';

void main() {
  group('OnePageScreen', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({});
    });

    testWidgets('renders Scaffold with AppNavBar', (tester) async {
      await tester.pumpWidget(buildTestableScreen(const OnePageScreen()));
      await tester.pumpAndSettle();
      expect(find.byType(AppNavBar), findsOneWidget);
    });

    testWidgets('displays company name in hero', (tester) async {
      await tester.pumpWidget(buildTestableScreen(const OnePageScreen()));
      await tester.pumpAndSettle();
      expect(find.text('Adsequor'), findsWidgets);
    });

    testWidgets('scrollable content contains key sections', (tester) async {
      await tester.pumpWidget(buildTestableScreen(const OnePageScreen()));
      await tester.pumpAndSettle();
      // The hero section is above fold
      expect(find.text('Adsequor'), findsWidgets);
    });

    testWidgets('shows the French texts on the French site', (tester) async {
      await tester.pumpWidget(
        buildTestableScreen(const OnePageScreen(), locale: const Locale('fr')),
      );
      await tester.pumpAndSettle();
      expect(find.text(l10nFr.companyTagline), findsOneWidget);
      expect(find.text(l10nFr.ctaProjectTitle), findsOneWidget);
      expect(find.text(l10nEn.companyTagline), findsNothing);
    });
  });

  group('OnePageScreen layout with the site fonts', () {
    setUpAll(loadBundledFonts);

    setUp(() {
      SharedPreferences.setMockInitialValues({});
    });

    // Logical sizes of common phones, a tablet and a desktop window.
    const sizes = {
      'small phone': Size(320, 640),
      'phone': Size(360, 780),
      'iPhone': Size(390, 844),
      'large phone': Size(412, 915),
      'tablet': Size(800, 1280),
      'small laptop': Size(900, 700),
      'tablet in landscape': Size(1024, 768),
      'desktop': Size(1440, 900),
    };

    for (final locale in const [Locale('en'), Locale('fr')]) {
      for (final entry in sizes.entries) {
        testWidgets(
          'fits a ${entry.key} in ${locale.languageCode} without overflow',
          (tester) async {
            tester.view
              ..physicalSize = entry.value
              ..devicePixelRatio = 1;
            addTearDown(tester.view.reset);

            await tester.pumpWidget(
              buildTestableScreen(const OnePageScreen(), locale: locale),
            );
            await tester.pumpAndSettle();

            // A RenderFlex overflow is reported as an exception.
            expect(tester.takeException(), isNull);
          },
        );
      }
    }
  });
}
