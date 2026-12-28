import 'package:adsequor_fr/l10n/gen/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The language chosen with the language switch, or `null` to follow the
/// browser's language.
final localeProvider = NotifierProvider<LocaleNotifier, Locale?>(
  LocaleNotifier.new,
);

/// Keeps the language chosen with the language switch across visits.
class LocaleNotifier extends Notifier<Locale?> {
  /// Key of the saved language code in the shared preferences.
  ///
  /// `web/index.html` reads it too (as `flutter.locale` in local storage) to
  /// show its loading text in the same language.
  static const String preferenceKey = 'locale';

  bool _disposed = false;

  @override
  Locale? build() {
    ref.onDispose(() => _disposed = true);
    _loadSavedLocale();
    return null;
  }

  /// Shows the site in [locale] and remembers the choice.
  Future<void> setLocale(Locale locale) async {
    state = locale;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(preferenceKey, locale.languageCode);
  }

  Future<void> _loadSavedLocale() async {
    final prefs = await SharedPreferences.getInstance();
    final code = prefs.getString(preferenceKey);
    // A choice made while loading wins over the saved one.
    if (_disposed || code == null || state != null) return;
    final isSupported = AppLocalizations.supportedLocales.any(
      (locale) => locale.languageCode == code,
    );
    if (isSupported) state = Locale(code);
  }
}
