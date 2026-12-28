import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:adsequor_fr/widgets/app_nav_bar.dart';
import 'package:adsequor_fr/widgets/language_switcher.dart';
import 'package:adsequor_fr/widgets/theme_switcher.dart';
import '../helpers/test_helper.dart';

void main() {
  group('AppNavBar', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({});
    });

    testWidgets('displays company name', (tester) async {
      await tester.pumpWidget(
        buildTestableScreen(const AppNavBar(currentPage: 'home')),
      );
      await tester.pumpAndSettle();
      expect(find.text('Adsequor'), findsOneWidget);
    });

    testWidgets('contains Schedule Now button', (tester) async {
      await tester.pumpWidget(
        buildTestableScreen(const AppNavBar(currentPage: 'home')),
      );
      await tester.pumpAndSettle();
      expect(find.text('Schedule Now'), findsOneWidget);
    });

    testWidgets('has the language switch next to the theme switch', (
      tester,
    ) async {
      await tester.pumpWidget(
        buildTestableScreen(const AppNavBar(currentPage: 'home')),
      );
      await tester.pumpAndSettle();
      final language = tester.getRect(find.byType(LanguageSwitcher));
      final theme = tester.getRect(find.byType(ThemeSwitcher));
      expect(language.right, moreOrLessEquals(theme.left));
    });

    testWidgets('has preferred size', (tester) async {
      const navBar = AppNavBar(currentPage: 'home');
      expect(navBar.preferredSize.height, isPositive);
    });
  });
}
