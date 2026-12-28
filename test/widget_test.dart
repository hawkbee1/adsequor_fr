import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:adsequor_fr/main.dart';
import 'package:adsequor_fr/screens/one_page_screen.dart';
import 'package:adsequor_fr/widgets/language_switcher.dart';

import 'helpers/test_helper.dart';

void main() {
  group('MyApp', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({});
    });

    /// Pretends the browser asks for [locales].
    void setBrowserLocales(WidgetTester tester, List<Locale> locales) {
      tester.platformDispatcher.localesTestValue = locales;
      addTearDown(tester.platformDispatcher.clearLocalesTestValue);
    }

    testWidgets('renders MaterialApp with OnePageScreen', (tester) async {
      await tester.pumpWidget(const ProviderScope(child: MyApp()));
      await tester.pumpAndSettle();
      expect(find.byType(MaterialApp), findsOneWidget);
      expect(find.byType(OnePageScreen), findsOneWidget);
    });

    testWidgets('has a descriptive tab title in the language shown', (
      tester,
    ) async {
      setBrowserLocales(tester, const [Locale('en', 'US')]);
      await tester.pumpWidget(const ProviderScope(child: MyApp()));
      await tester.pumpAndSettle();
      expect(tester.widget<Title>(find.byType(Title)).title, l10nEn.appTitle);
      expect(l10nEn.appTitle, startsWith('Adsequor — '));
    });

    testWidgets('does not show debug banner', (tester) async {
      await tester.pumpWidget(const ProviderScope(child: MyApp()));
      await tester.pumpAndSettle();
      final MaterialApp app = tester.widget(find.byType(MaterialApp));
      expect(app.debugShowCheckedModeBanner, false);
    });

    testWidgets('is in French when the browser is French', (tester) async {
      setBrowserLocales(tester, const [Locale('fr', 'FR')]);
      await tester.pumpWidget(const ProviderScope(child: MyApp()));
      await tester.pumpAndSettle();
      expect(find.text(l10nFr.techStackTitle), findsOneWidget);
      expect(tester.widget<Title>(find.byType(Title)).title, l10nFr.appTitle);
    });

    testWidgets('is in English for a language the site does not have', (
      tester,
    ) async {
      setBrowserLocales(tester, const [Locale('de', 'DE')]);
      await tester.pumpWidget(const ProviderScope(child: MyApp()));
      await tester.pumpAndSettle();
      expect(find.text(l10nEn.techStackTitle), findsOneWidget);
    });

    testWidgets('uses the language chosen on a previous visit', (tester) async {
      SharedPreferences.setMockInitialValues({'locale': 'fr'});
      setBrowserLocales(tester, const [Locale('en', 'US')]);
      await tester.pumpWidget(const ProviderScope(child: MyApp()));
      await tester.pumpAndSettle();
      expect(find.text(l10nFr.techStackTitle), findsOneWidget);
    });

    testWidgets('the switch in the top bar changes the language', (
      tester,
    ) async {
      setBrowserLocales(tester, const [Locale('en', 'US')]);
      await tester.pumpWidget(const ProviderScope(child: MyApp()));
      await tester.pumpAndSettle();
      expect(find.text(l10nEn.techStackTitle), findsOneWidget);

      await tester.tap(find.byType(LanguageSwitcher));
      await tester.pumpAndSettle();
      expect(find.text(l10nFr.techStackTitle), findsOneWidget);
      expect(find.text(l10nEn.techStackTitle), findsNothing);
    });
  });
}
