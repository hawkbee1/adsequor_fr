import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:adsequor_fr/widgets/theme_switcher.dart';

import '../helpers/test_helper.dart';

void main() {
  group('ThemeSwitcher', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({});
    });

    testWidgets('displays brightness_auto icon initially', (tester) async {
      await tester.pumpWidget(buildTestableWidget(const ThemeSwitcher()));
      expect(find.byIcon(Icons.brightness_auto), findsOneWidget);
      expect(find.byTooltip('System Theme'), findsOneWidget);
    });

    testWidgets('cycles icon on tap', (tester) async {
      await tester.pumpWidget(buildTestableWidget(const ThemeSwitcher()));
      // System -> Light
      await tester.tap(find.byType(IconButton));
      await tester.pumpAndSettle();
      expect(find.byIcon(Icons.light_mode), findsOneWidget);

      // Light -> Dark
      await tester.tap(find.byType(IconButton));
      await tester.pumpAndSettle();
      expect(find.byIcon(Icons.dark_mode), findsOneWidget);

      // Dark -> System
      await tester.tap(find.byType(IconButton));
      await tester.pumpAndSettle();
      expect(find.byIcon(Icons.brightness_auto), findsOneWidget);
    });

    testWidgets('has French tooltips on the French site', (tester) async {
      await tester.pumpWidget(
        buildTestableWidget(const ThemeSwitcher(), locale: const Locale('fr')),
      );
      expect(find.byTooltip('Thème du système'), findsOneWidget);
      await tester.tap(find.byType(IconButton));
      await tester.pumpAndSettle();
      expect(find.byTooltip('Thème clair'), findsOneWidget);
      await tester.tap(find.byType(IconButton));
      await tester.pumpAndSettle();
      expect(find.byTooltip('Thème sombre'), findsOneWidget);
    });
  });
}
