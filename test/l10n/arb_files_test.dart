import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

Map<String, String> _messages(String locale) {
  final json =
      jsonDecode(File('lib/l10n/arb/app_$locale.arb').readAsStringSync())
          as Map<String, dynamic>;
  return {
    for (final entry in json.entries)
      if (!entry.key.startsWith('@')) entry.key: entry.value as String,
  };
}

Set<String> _placeholders(String message) =>
    RegExp(r'\{(\w+)\}').allMatches(message).map((m) => m.group(1)!).toSet();

void main() {
  final english = _messages('en');
  final french = _messages('fr');

  test('French has every English message and nothing else', () {
    expect(french.keys.toSet(), english.keys.toSet());
  });

  test('French messages keep the placeholders of the English ones', () {
    for (final key in english.keys) {
      expect(
        _placeholders(french[key]!),
        _placeholders(english[key]!),
        reason: key,
      );
    }
  });

  test('French messages are translated', () {
    // Messages that are the same in both languages on purpose.
    const same = {'companyValuePerformance'};
    for (final key in english.keys.where((key) => !same.contains(key))) {
      expect(french[key], isNot(english[key]), reason: key);
    }
  });

  test('French uses no-break spaces before double punctuation', () {
    for (final entry in french.entries) {
      expect(
        entry.value,
        isNot(matches(RegExp(r' [:;?!%]'))),
        reason: '${entry.key}: use \\u00a0 before : ; ? ! %',
      );
    }
  });
}
