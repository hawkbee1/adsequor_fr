import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import '../helpers/test_helper.dart';

final String _html = File('web/index.html').readAsStringSync();

/// The `content` of the `<meta>` tag whose [attribute] is [name].
String? _meta(String name, {String attribute = 'name'}) => RegExp(
  '<meta $attribute="${RegExp.escape(name)}" content="([^"]*)"',
).firstMatch(_html)?.group(1);

void main() {
  group('web/index.html', () {
    test('is in French by default', () {
      expect(_html, contains('<html lang="fr">'));
    });

    test('has the French title of the app', () {
      final title = RegExp('<title>(.*)</title>').firstMatch(_html)?.group(1);
      expect(title, l10nFr.appTitle);
    });

    test('has a real description, short enough for search results', () {
      final description = _meta('description');
      expect(description, isNotNull);
      expect(description, isNot(contains('Flutter project')));
      expect(description, startsWith('Adsequor '));
      expect(description!.length, inInclusiveRange(70, 180));
    });

    test('has the Open Graph tags of a shared link', () {
      expect(_meta('og:type', attribute: 'property'), 'website');
      expect(_meta('og:site_name', attribute: 'property'), 'Adsequor');
      expect(_meta('og:locale', attribute: 'property'), 'fr_FR');
      expect(_meta('og:title', attribute: 'property'), l10nFr.appTitle);
      expect(
        _meta('og:description', attribute: 'property'),
        _meta('description'),
      );
    });

    test('shares a picture that the build contains', () {
      final image = _meta('og:image', attribute: 'property')!;
      const prefix = 'https://adsequor.fr/assets/';
      expect(image, startsWith(prefix));
      // Flutter serves the asset "assets/x.png" at "assets/assets/x.png".
      final asset = image.substring(prefix.length);
      expect(File(asset).existsSync(), isTrue, reason: asset);
      expect(
        File('pubspec.yaml').readAsStringSync(),
        contains('- $asset\n'),
        reason: '$asset must be declared in pubspec.yaml to be in the build',
      );
    });

    test('lays the page out for phones before Flutter starts', () {
      expect(_meta('viewport'), contains('width=device-width'));
    });

    test('shows the name and one sentence in both languages at once', () {
      final splash = RegExp(
        r'<div id="splash">([\s\S]*?)</div>\s*<script>',
      ).firstMatch(_html)?.group(1);
      expect(splash, isNotNull);
      expect(splash, contains('<h1>Adsequor</h1>'));
      expect(splash, contains('Des applications Flutter et Appwrite'));
      expect(splash, contains('data-en="Flutter and Appwrite applications'));
      expect(_html, contains("'flutter-first-frame'"));
    });
  });

  group('web/manifest.json', () {
    final manifest =
        jsonDecode(File('web/manifest.json').readAsStringSync())
            as Map<String, dynamic>;

    test('names the site', () {
      expect(manifest['name'], l10nFr.appTitle);
      expect(manifest['short_name'], 'Adsequor');
      expect(manifest['lang'], 'fr');
    });

    test('has the description of index.html', () {
      expect(manifest['description'], _meta('description'));
    });
  });
}
