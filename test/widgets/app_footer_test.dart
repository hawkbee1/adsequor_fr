import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:adsequor_fr/widgets/app_footer.dart';

import '../helpers/fake_url_launcher.dart';
import '../helpers/test_helper.dart';

void main() {
  group('AppFooter', () {
    testWidgets('displays company name', (tester) async {
      await tester.pumpWidget(
        buildTestableWidget(const SingleChildScrollView(child: AppFooter())),
      );
      expect(find.text('Adsequor'), findsOneWidget);
    });

    testWidgets('displays location', (tester) async {
      await tester.pumpWidget(
        buildTestableWidget(const SingleChildScrollView(child: AppFooter())),
      );
      expect(find.text('Normandy, France'), findsOneWidget);
    });

    testWidgets('displays founded year', (tester) async {
      await tester.pumpWidget(
        buildTestableWidget(const SingleChildScrollView(child: AppFooter())),
      );
      expect(find.text('Founded in 2002'), findsOneWidget);
    });

    testWidgets('displays Built with Flutter', (tester) async {
      await tester.pumpWidget(
        buildTestableWidget(const SingleChildScrollView(child: AppFooter())),
      );
      expect(find.text('Built with Flutter'), findsOneWidget);
    });

    testWidgets('is written in French on the French site', (tester) async {
      await tester.pumpWidget(
        buildTestableWidget(
          const SingleChildScrollView(child: AppFooter()),
          locale: const Locale('fr'),
        ),
      );
      expect(find.text('Normandie, France'), findsOneWidget);
      expect(find.text('Fondée en 2002'), findsOneWidget);
      expect(find.text('Réalisé avec Flutter'), findsOneWidget);
      expect(
        find.text('© ${DateTime.now().year} Adsequor. Tous droits réservés.'),
        findsOneWidget,
      );
    });

    testWidgets('contains social buttons', (tester) async {
      await tester.pumpWidget(
        buildTestableWidget(const SingleChildScrollView(child: AppFooter())),
      );
      expect(find.byTooltip('LinkedIn'), findsOneWidget);
      expect(find.byTooltip('GitHub'), findsOneWidget);
    });

    testWidgets('social buttons open LinkedIn and GitHub', (tester) async {
      final launcher = installFakeUrlLauncher();
      await tester.pumpWidget(
        buildTestableWidget(const SingleChildScrollView(child: AppFooter())),
      );
      await tester.tap(find.byTooltip('LinkedIn'));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('GitHub'));
      await tester.pumpAndSettle();
      expect(launcher.launched, [
        'https://www.linkedin.com/in/hawkbee',
        'https://github.com/hawkbee1',
      ]);
    });
  });
}
