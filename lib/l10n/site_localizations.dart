import 'package:adsequor_fr/l10n/gen/app_localizations.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

/// The localization delegates of the site: its own texts, and Flutter's
/// (tooltips, the copy menu of selected text…), in English and French only.
///
/// Flutter's ready-made delegates (`GlobalMaterialLocalizations.delegate` and
/// its Cupertino and Widgets siblings) carry the texts and date formats of
/// some 80 languages: about 300 KB of JavaScript that every phone would
/// download and parse for a site in two languages.
const List<LocalizationsDelegate<Object?>> siteLocalizationsDelegates = [
  AppLocalizations.delegate,
  _MaterialDelegate(),
  _CupertinoDelegate(),
  _WidgetsDelegate(),
];

bool _isSupported(Locale locale) =>
    AppLocalizations.delegate.isSupported(locale);

bool _isFrench(Locale locale) => locale.languageCode == 'fr';

/// The locale of the date and number formats given to Flutter's widgets.
///
/// The site shows no date, time or number through them (no date or time
/// picker), so they get intl's built-in English formats, which need no locale
/// data. Before adding such a widget, load the French data with intl's
/// `initializeDateFormatting` and pass the locale of the page instead.
const String _formatLocale = 'en_US';

class _MaterialDelegate extends LocalizationsDelegate<MaterialLocalizations> {
  const _MaterialDelegate();

  @override
  bool isSupported(Locale locale) => _isSupported(locale);

  @override
  Future<MaterialLocalizations> load(Locale locale) {
    final fullYearFormat = intl.DateFormat.y(_formatLocale);
    final compactDateFormat = intl.DateFormat.yMd(_formatLocale);
    final shortDateFormat = intl.DateFormat.yMMMd(_formatLocale);
    final mediumDateFormat = intl.DateFormat.MMMEd(_formatLocale);
    final longDateFormat = intl.DateFormat.yMMMMEEEEd(_formatLocale);
    final yearMonthFormat = intl.DateFormat.yMMMM(_formatLocale);
    final shortMonthDayFormat = intl.DateFormat.MMMd(_formatLocale);
    final decimalFormat = intl.NumberFormat.decimalPattern(_formatLocale);
    final twoDigitZeroPaddedFormat = intl.NumberFormat('00', _formatLocale);
    return SynchronousFuture(
      _isFrench(locale)
          ? MaterialLocalizationFr(
              fullYearFormat: fullYearFormat,
              compactDateFormat: compactDateFormat,
              shortDateFormat: shortDateFormat,
              mediumDateFormat: mediumDateFormat,
              longDateFormat: longDateFormat,
              yearMonthFormat: yearMonthFormat,
              shortMonthDayFormat: shortMonthDayFormat,
              decimalFormat: decimalFormat,
              twoDigitZeroPaddedFormat: twoDigitZeroPaddedFormat,
            )
          : MaterialLocalizationEn(
              fullYearFormat: fullYearFormat,
              compactDateFormat: compactDateFormat,
              shortDateFormat: shortDateFormat,
              mediumDateFormat: mediumDateFormat,
              longDateFormat: longDateFormat,
              yearMonthFormat: yearMonthFormat,
              shortMonthDayFormat: shortMonthDayFormat,
              decimalFormat: decimalFormat,
              twoDigitZeroPaddedFormat: twoDigitZeroPaddedFormat,
            ),
    );
  }

  @override
  bool shouldReload(_MaterialDelegate old) => false;
}

/// Cupertino texts: the copy menu of selected text on iPhones and iPads.
class _CupertinoDelegate extends LocalizationsDelegate<CupertinoLocalizations> {
  const _CupertinoDelegate();

  @override
  bool isSupported(Locale locale) => _isSupported(locale);

  @override
  Future<CupertinoLocalizations> load(Locale locale) {
    final fullYearFormat = intl.DateFormat.y(_formatLocale);
    final dayFormat = intl.DateFormat.d(_formatLocale);
    final weekdayFormat = intl.DateFormat.E(_formatLocale);
    final mediumDateFormat = intl.DateFormat.MMMEd(_formatLocale);
    final singleDigitHourFormat = intl.DateFormat('HH', _formatLocale);
    final singleDigitMinuteFormat = intl.DateFormat.m(_formatLocale);
    final doubleDigitMinuteFormat = intl.DateFormat('mm', _formatLocale);
    final singleDigitSecondFormat = intl.DateFormat.s(_formatLocale);
    final decimalFormat = intl.NumberFormat.decimalPattern(_formatLocale);
    return SynchronousFuture(
      _isFrench(locale)
          ? CupertinoLocalizationFr(
              fullYearFormat: fullYearFormat,
              dayFormat: dayFormat,
              weekdayFormat: weekdayFormat,
              mediumDateFormat: mediumDateFormat,
              singleDigitHourFormat: singleDigitHourFormat,
              singleDigitMinuteFormat: singleDigitMinuteFormat,
              doubleDigitMinuteFormat: doubleDigitMinuteFormat,
              singleDigitSecondFormat: singleDigitSecondFormat,
              decimalFormat: decimalFormat,
            )
          : CupertinoLocalizationEn(
              fullYearFormat: fullYearFormat,
              dayFormat: dayFormat,
              weekdayFormat: weekdayFormat,
              mediumDateFormat: mediumDateFormat,
              singleDigitHourFormat: singleDigitHourFormat,
              singleDigitMinuteFormat: singleDigitMinuteFormat,
              doubleDigitMinuteFormat: doubleDigitMinuteFormat,
              singleDigitSecondFormat: singleDigitSecondFormat,
              decimalFormat: decimalFormat,
            ),
    );
  }

  @override
  bool shouldReload(_CupertinoDelegate old) => false;
}

class _WidgetsDelegate extends LocalizationsDelegate<WidgetsLocalizations> {
  const _WidgetsDelegate();

  @override
  bool isSupported(Locale locale) => _isSupported(locale);

  @override
  Future<WidgetsLocalizations> load(Locale locale) => SynchronousFuture(
    _isFrench(locale)
        ? const WidgetsLocalizationFr()
        : const WidgetsLocalizationEn(),
  );

  @override
  bool shouldReload(_WidgetsDelegate old) => false;
}
