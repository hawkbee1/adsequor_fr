import 'package:adsequor_fr/l10n/site_localizations.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// The Material, Cupertino and Widgets texts of a page in [locale].
Future<(MaterialLocalizations, CupertinoLocalizations, WidgetsLocalizations)>
_textsIn(WidgetTester tester, Locale locale) async {
  late BuildContext context;
  await tester.pumpWidget(
    Localizations(
      locale: locale,
      delegates: siteLocalizationsDelegates,
      child: Builder(
        builder: (c) {
          context = c;
          return const SizedBox();
        },
      ),
    ),
  );
  return (
    MaterialLocalizations.of(context),
    CupertinoLocalizations.of(context),
    WidgetsLocalizations.of(context),
  );
}

void main() {
  group('siteLocalizationsDelegates', () {
    testWidgets('give French texts to Flutter widgets on the French site', (
      tester,
    ) async {
      final (material, cupertino, widgets) = await _textsIn(
        tester,
        const Locale('fr'),
      );
      expect(material.copyButtonLabel, 'Copier');
      expect(material.selectAllButtonLabel, 'Tout sélectionner');
      expect(cupertino.copyButtonLabel, 'Copier');
      expect(widgets.copyButtonLabel, 'Copier');
      expect(widgets.textDirection, TextDirection.ltr);
    });

    testWidgets('give English texts on the English site', (tester) async {
      final (material, cupertino, widgets) = await _textsIn(
        tester,
        const Locale('en'),
      );
      expect(material.copyButtonLabel, 'Copy');
      expect(cupertino.selectAllButtonLabel, 'Select All');
      expect(widgets.copyButtonLabel, 'Copy');
    });

    testWidgets('format years without loading date data', (tester) async {
      final (material, cupertino, _) = await _textsIn(
        tester,
        const Locale('fr'),
      );
      expect(material.formatYear(DateTime(2002)), '2002');
      expect(cupertino.datePickerYear(2002), '2002');
    });

    test('support only the languages of the site', () {
      for (final delegate in siteLocalizationsDelegates) {
        expect(delegate.isSupported(const Locale('fr', 'FR')), isTrue);
        expect(delegate.isSupported(const Locale('en', 'GB')), isTrue);
        expect(delegate.isSupported(const Locale('de')), isFalse);
        expect(delegate.shouldReload(delegate), isFalse);
      }
    });
  });
}
