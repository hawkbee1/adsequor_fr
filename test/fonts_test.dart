import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';

import 'helpers/test_helper.dart';

/// Code points mapped by the cmap table of the TrueType font in [bytes]
/// (formats 4 and 12, which is what the bundled fonts use).
Set<int> _mappedCodePoints(Uint8List bytes) {
  final data = ByteData.sublistView(bytes);
  var cmap = -1;
  for (var i = 0; i < data.getUint16(4); i++) {
    final record = 12 + i * 16;
    if (ascii.decode(bytes.sublist(record, record + 4)) == 'cmap') {
      cmap = data.getUint32(record + 8);
    }
  }
  expect(cmap, isNonNegative, reason: 'font without cmap table');
  final result = <int>{};
  for (var i = 0; i < data.getUint16(cmap + 2); i++) {
    final table = cmap + data.getUint32(cmap + 8 + i * 8);
    switch (data.getUint16(table)) {
      case 4:
        final segments = data.getUint16(table + 6) ~/ 2;
        for (var s = 0; s < segments; s++) {
          final end = data.getUint16(table + 14 + s * 2);
          final start = data.getUint16(table + 16 + segments * 2 + s * 2);
          if (start == 0xFFFF) continue;
          for (var c = start; c <= end; c++) {
            result.add(c);
          }
        }
      case 12:
        for (var g = 0; g < data.getUint32(table + 12); g++) {
          final group = table + 16 + g * 12;
          for (
            var c = data.getUint32(group);
            c <= data.getUint32(group + 4);
            c++
          ) {
            result.add(c);
          }
        }
    }
  }
  return result;
}

/// Every character of every message of the ARB files.
Set<int> _charactersOfTheSite() {
  final characters = <int>{};
  for (final file in Directory('lib/l10n/arb').listSync().whereType<File>()) {
    final messages =
        jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
    for (final entry in messages.entries) {
      if (entry.key.startsWith('@')) continue;
      characters.addAll((entry.value as String).runes.where((c) => c >= 0x20));
    }
  }
  return characters;
}

void main() {
  final characters = _charactersOfTheSite();

  test('the site uses accented French letters', () {
    expect(characters, containsAll('éèàçô’ '.runes));
  });

  for (final path in bundledFonts.values.expand((paths) => paths)) {
    test('$path has every character the texts use', () {
      final mapped = _mappedCodePoints(File(path).readAsBytesSync());
      final missing = characters
          .difference(mapped)
          .map(
            (c) =>
                'U+${c.toRadixString(16).toUpperCase().padLeft(4, '0')} '
                '"${String.fromCharCode(c)}"',
          );
      expect(
        missing,
        isEmpty,
        reason:
            'Missing characters would make the browser download a fallback '
            'font. Add them to the fonts (see assets/fonts/README.md) or '
            'write the text without them.',
      );
    });

    test('$path is small (a Latin subset)', () {
      expect(File(path).lengthSync(), lessThan(45 * 1024));
    });
  }

  test('pubspec.yaml declares exactly the bundled font files', () {
    final pubspec = File('pubspec.yaml').readAsStringSync();
    final declared = RegExp(
      r'asset: (assets/fonts/\S+)',
    ).allMatches(pubspec).map((m) => m.group(1)).toSet();
    expect(declared, bundledFonts.values.expand((paths) => paths).toSet());
  });
}
