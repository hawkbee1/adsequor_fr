import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:url_launcher/link.dart';
import 'package:adsequor_fr/widgets/schedule_now.dart';

import '../helpers/fake_url_launcher.dart';
import '../helpers/test_helper.dart';

void main() {
  group('ScheduleNow', () {
    testWidgets('displays Schedule Now text', (tester) async {
      await tester.pumpWidget(buildTestableWidget(const ScheduleNow()));
      expect(find.text('Schedule Now'), findsOneWidget);
    });

    testWidgets('displays a short French label', (tester) async {
      await tester.pumpWidget(
        buildTestableWidget(const ScheduleNow(), locale: const Locale('fr')),
      );
      expect(find.text('Réserver'), findsOneWidget);
    });

    testWidgets('is an ElevatedButton', (tester) async {
      await tester.pumpWidget(buildTestableWidget(const ScheduleNow()));
      expect(find.byType(ElevatedButton), findsOneWidget);
    });

    testWidgets('is a link to the booking page, opened in a new tab', (
      tester,
    ) async {
      await tester.pumpWidget(buildTestableWidget(const ScheduleNow()));
      final link = tester.widget<Link>(find.byType(Link));
      expect(
        link.uri,
        Uri.parse('https://calendly.com/romuald-barbe/prendre-un-the'),
      );
      expect(link.target, LinkTarget.blank);
    });

    testWidgets('opens the booking page when tapped', (tester) async {
      final launcher = installFakeUrlLauncher();
      await tester.pumpWidget(buildTestableWidget(const ScheduleNow()));
      await tester.tap(find.byType(ElevatedButton));
      await tester.pumpAndSettle();
      expect(launcher.launched, [
        'https://calendly.com/romuald-barbe/prendre-un-the',
      ]);
    });
  });
}
