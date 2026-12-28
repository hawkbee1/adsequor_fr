import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:adsequor_fr/providers/locale_provider.dart';

void main() {
  group('LocaleNotifier', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({});
    });

    /// Reads the provider, then lets the saved choice load.
    Future<Locale?> settledLocale(ProviderContainer container) async {
      container.read(localeProvider);
      await Future<void>.delayed(Duration.zero);
      return container.read(localeProvider);
    }

    test('follows the browser (null) when nothing was chosen', () async {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      expect(container.read(localeProvider), isNull);
      expect(await settledLocale(container), isNull);
    });

    test('setLocale shows the language and saves it', () async {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      await container
          .read(localeProvider.notifier)
          .setLocale(const Locale('fr'));

      expect(container.read(localeProvider), const Locale('fr'));
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString(LocaleNotifier.preferenceKey), 'fr');
    });

    test('restores a saved language', () async {
      SharedPreferences.setMockInitialValues({'locale': 'fr'});
      final container = ProviderContainer();
      addTearDown(container.dispose);

      expect(await settledLocale(container), const Locale('fr'));
    });

    test('ignores a saved language the site does not have', () async {
      SharedPreferences.setMockInitialValues({'locale': 'de'});
      final container = ProviderContainer();
      addTearDown(container.dispose);

      expect(await settledLocale(container), isNull);
    });

    test('a choice made while loading wins over the saved one', () async {
      SharedPreferences.setMockInitialValues({'locale': 'fr'});
      final container = ProviderContainer();
      addTearDown(container.dispose);

      container.read(localeProvider);
      await container
          .read(localeProvider.notifier)
          .setLocale(const Locale('en'));
      await Future<void>.delayed(Duration.zero);

      expect(container.read(localeProvider), const Locale('en'));
    });

    test('does not update after being disposed', () async {
      SharedPreferences.setMockInitialValues({'locale': 'fr'});
      final container = ProviderContainer();
      container.read(localeProvider);
      container.dispose();
      // Loading finishes after disposal without throwing.
      await Future<void>.delayed(Duration.zero);
    });
  });
}
