import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:adsequor_fr/l10n/gen/app_localizations.dart';
import 'package:adsequor_fr/l10n/site_localizations.dart';
import 'package:adsequor_fr/providers/locale_provider.dart';
import 'package:adsequor_fr/widgets/language_switcher.dart';

/// An app whose language follows [localeProvider], like the real one.
class _App extends ConsumerWidget {
  const _App();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      locale: ref.watch(localeProvider) ?? const Locale('en'),
      localizationsDelegates: siteLocalizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: const Scaffold(body: Center(child: LanguageSwitcher())),
    );
  }
}

void main() {
  group('LanguageSwitcher', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({});
    });

    testWidgets('offers French, in French, on the English site', (
      tester,
    ) async {
      await tester.pumpWidget(const ProviderScope(child: _App()));
      await tester.pumpAndSettle();
      expect(find.text('FR'), findsOneWidget);
      expect(find.byTooltip('Voir le site en français'), findsOneWidget);
    });

    testWidgets('switches to French, then back to English', (tester) async {
      await tester.pumpWidget(const ProviderScope(child: _App()));
      await tester.pumpAndSettle();

      await tester.tap(find.byType(LanguageSwitcher));
      await tester.pumpAndSettle();
      expect(find.text('EN'), findsOneWidget);
      expect(find.byTooltip('View this site in English'), findsOneWidget);

      await tester.tap(find.byType(LanguageSwitcher));
      await tester.pumpAndSettle();
      expect(find.text('FR'), findsOneWidget);

      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString(LocaleNotifier.preferenceKey), 'en');
    });
  });
}
