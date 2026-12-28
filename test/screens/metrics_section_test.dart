import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:adsequor_fr/screens/metrics_section.dart';

import '../helpers/fake_url_launcher.dart';
import '../helpers/test_helper.dart';

void main() {
  group('MetricsSection', () {
    testWidgets('displays header title', (tester) async {
      await tester.pumpWidget(
        buildTestableWidget(
          const SingleChildScrollView(child: MetricsSection()),
        ),
      );
      expect(find.text('Why This Stack?'), findsOneWidget);
    });

    testWidgets('displays metric headlines', (tester) async {
      await tester.pumpWidget(
        buildTestableWidget(
          const SingleChildScrollView(child: MetricsSection()),
        ),
      );
      expect(find.text('60% faster development'), findsOneWidget);
      expect(find.text('Up to 50% less code'), findsOneWidget);
      expect(find.text('700% infrastructure savings'), findsOneWidget);
    });

    testWidgets('displays source labels as links', (tester) async {
      await tester.pumpWidget(
        buildTestableWidget(
          const SingleChildScrollView(child: MetricsSection()),
        ),
      );
      expect(find.text('Appwrite — DevKind Case Study'), findsOneWidget);
      expect(find.text('Surf — Flutter vs Native'), findsOneWidget);
    });

    testWidgets('is written in French on the French site', (tester) async {
      await tester.pumpWidget(
        buildTestableWidget(
          const SingleChildScrollView(child: MetricsSection()),
          locale: const Locale('fr'),
        ),
      );
      expect(find.text('Pourquoi ces technologies ?'), findsOneWidget);
      expect(find.text('Jusqu’à 50 % de code en moins'), findsOneWidget);
      expect(find.text('Surf — Flutter vs natif'), findsOneWidget);
    });

    testWidgets('source labels open their source', (tester) async {
      final launcher = installFakeUrlLauncher();
      await tester.pumpWidget(
        buildTestableWidget(
          const SingleChildScrollView(child: MetricsSection()),
        ),
      );
      for (final label in [
        'Appwrite — DevKind Case Study',
        'Surf — Flutter vs Native',
      ]) {
        await tester.ensureVisible(find.text(label));
        await tester.pumpAndSettle();
        await tester.tap(find.text(label));
        await tester.pumpAndSettle();
      }
      expect(launcher.launched, [
        'https://appwrite.io/blog/post/customer-story-storealert',
        'https://surf.dev/flutter-vs-native/',
      ]);
    });
  });
}
