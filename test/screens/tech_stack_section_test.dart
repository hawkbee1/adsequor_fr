import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:adsequor_fr/screens/tech_stack_section.dart';

import '../helpers/fake_url_launcher.dart';
import '../helpers/test_helper.dart';

void main() {
  group('TechStackSection', () {
    testWidgets('displays header title', (tester) async {
      await tester.pumpWidget(
        buildTestableWidget(
          const SingleChildScrollView(child: TechStackSection()),
        ),
      );
      expect(find.text('Our Technology Stack'), findsOneWidget);
    });

    testWidgets('displays tech component names', (tester) async {
      await tester.pumpWidget(
        buildTestableWidget(
          const SingleChildScrollView(child: TechStackSection()),
        ),
      );
      // Each tech name appears in both the logo tooltip and the card title
      expect(find.text('Flutter'), findsWidgets);
      expect(find.text('Dart'), findsWidgets);
      expect(find.text('Appwrite'), findsWidgets);
    });

    testWidgets('displays Learn more buttons', (tester) async {
      await tester.pumpWidget(
        buildTestableWidget(
          const SingleChildScrollView(child: TechStackSection()),
        ),
      );
      expect(find.text('Learn more about Flutter'), findsOneWidget);
      expect(find.text('Learn more about Dart'), findsOneWidget);
      expect(find.text('Learn more about Appwrite'), findsOneWidget);
    });

    testWidgets('is written in French on the French site', (tester) async {
      await tester.pumpWidget(
        buildTestableWidget(
          const SingleChildScrollView(child: TechStackSection()),
          locale: const Locale('fr'),
        ),
      );
      expect(find.text('Nos technologies'), findsOneWidget);
      expect(find.text('En savoir plus sur Flutter'), findsOneWidget);
      expect(find.byTooltip('Visiter le site de Dart'), findsOneWidget);
    });

    testWidgets('logos and Learn more buttons open the official sites', (
      tester,
    ) async {
      final launcher = installFakeUrlLauncher();
      await tester.pumpWidget(
        buildTestableWidget(
          const SingleChildScrollView(child: TechStackSection()),
        ),
      );
      await tester.tap(find.byTooltip('Visit Appwrite website'));
      await tester.pumpAndSettle();
      for (final name in ['Flutter', 'Dart', 'Appwrite']) {
        final button = find.text('Learn more about $name');
        await tester.ensureVisible(button);
        await tester.pumpAndSettle();
        await tester.tap(button);
        await tester.pumpAndSettle();
      }
      expect(launcher.launched, [
        'https://appwrite.io/',
        'https://flutter.dev/',
        'https://dart.dev/',
        'https://appwrite.io/',
      ]);
    });
  });
}
