import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:adsequor_fr/l10n/gen/app_localizations.dart';
import 'package:adsequor_fr/l10n/site_localizations.dart';
import 'package:adsequor_fr/utils/app_theme.dart';

/// English texts, for tests outside a widget tree.
final AppLocalizations l10nEn = lookupAppLocalizations(const Locale('en'));

/// French texts, for tests outside a widget tree.
final AppLocalizations l10nFr = lookupAppLocalizations(const Locale('fr'));

/// Wraps a widget in the required providers for testing.
Widget buildTestableWidget(
  Widget child, {
  ThemeData? theme,
  Locale locale = const Locale('en'),
}) {
  return ProviderScope(
    child: MaterialApp(
      theme: theme ?? AppTheme.lightTheme,
      locale: locale,
      localizationsDelegates: siteLocalizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(body: child),
    ),
  );
}

/// Same as [buildTestableWidget] but sets widget as the home directly.
Widget buildTestableScreen(
  Widget child, {
  ThemeData? theme,
  Locale locale = const Locale('en'),
}) {
  return ProviderScope(
    child: MaterialApp(
      theme: theme ?? AppTheme.lightTheme,
      locale: locale,
      localizationsDelegates: siteLocalizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: child,
    ),
  );
}

/// The font files the site ships, as declared in pubspec.yaml.
const Map<String, List<String>> bundledFonts = {
  'Poppins': [
    'assets/fonts/Poppins-Regular.ttf',
    'assets/fonts/Poppins-Medium.ttf',
    'assets/fonts/Poppins-Bold.ttf',
    'assets/fonts/Poppins-Italic.ttf',
  ],
  'Roboto': ['assets/fonts/Roboto-Regular.ttf'],
};

/// Loads the bundled fonts, so that text is laid out as on the site rather
/// than with the square glyphs of the test font.
Future<void> loadBundledFonts() async {
  for (final entry in bundledFonts.entries) {
    final loader = FontLoader(entry.key);
    for (final path in entry.value) {
      loader.addFont(rootBundle.load(path));
    }
    await loader.load();
  }
}
