import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:adsequor_fr/screens/contact_widget.dart';

import '../helpers/fake_url_launcher.dart';
import '../helpers/test_helper.dart';

void main() {
  group('ContactWidget', () {
    testWidgets('displays header title', (tester) async {
      await tester.pumpWidget(
        buildTestableWidget(
          const SingleChildScrollView(child: ContactWidget()),
        ),
      );
      expect(find.text('Contact Us'), findsOneWidget);
    });

    testWidgets('displays Get In Touch section', (tester) async {
      await tester.pumpWidget(
        buildTestableWidget(
          const SingleChildScrollView(child: ContactWidget()),
        ),
      );
      expect(find.text('Get In Touch'), findsOneWidget);
    });

    testWidgets('displays contact methods', (tester) async {
      await tester.pumpWidget(
        buildTestableWidget(
          const SingleChildScrollView(child: ContactWidget()),
        ),
      );
      expect(find.text('Location'), findsOneWidget);
      expect(find.text('LinkedIn'), findsOneWidget);
      expect(find.text('GitHub'), findsOneWidget);
    });

    testWidgets('shows short addresses', (tester) async {
      await tester.pumpWidget(
        buildTestableWidget(
          const SingleChildScrollView(child: ContactWidget()),
        ),
      );
      expect(find.text('linkedin.com/in/hawkbee'), findsOneWidget);
      expect(find.text('github.com/hawkbee1'), findsOneWidget);
    });

    testWidgets('displays location icon', (tester) async {
      await tester.pumpWidget(
        buildTestableWidget(
          const SingleChildScrollView(child: ContactWidget()),
        ),
      );
      expect(find.byIcon(Icons.location_on_outlined), findsOneWidget);
    });

    testWidgets('is written in French on the French site', (tester) async {
      await tester.pumpWidget(
        buildTestableWidget(
          const SingleChildScrollView(child: ContactWidget()),
          locale: const Locale('fr'),
        ),
      );
      expect(find.text('Nous contacter'), findsOneWidget);
      expect(find.text('Localisation'), findsOneWidget);
      expect(find.text('Normandie, France'), findsOneWidget);
    });

    testWidgets('each contact method opens its page', (tester) async {
      final launcher = installFakeUrlLauncher();
      await tester.pumpWidget(
        buildTestableWidget(
          const SingleChildScrollView(child: ContactWidget()),
        ),
      );
      for (final title in ['Location', 'LinkedIn', 'GitHub']) {
        await tester.ensureVisible(find.text(title));
        await tester.pumpAndSettle();
        await tester.tap(find.text(title));
        await tester.pumpAndSettle();
      }
      expect(launcher.launched, [
        'https://www.google.com/maps/search/?api=1&query=Normandy%2C+France',
        'https://www.linkedin.com/in/hawkbee',
        'https://github.com/hawkbee1',
      ]);
    });
  });
}
