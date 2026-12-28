import 'package:flutter_test/flutter_test.dart';
import 'package:adsequor_fr/models/company.dart';

import '../helpers/test_helper.dart';

void main() {
  group('CompanyProfile', () {
    test('can be instantiated with required fields', () {
      const profile = CompanyProfile(
        name: 'Test',
        tagline: 'A tagline',
        foundedYear: '2020',
        description: 'desc',
        location: 'Paris',
        values: ['Quality'],
        contact: {'linkedin': 'test'},
      );
      expect(profile.name, 'Test');
      expect(profile.tagline, 'A tagline');
      expect(profile.foundedYear, '2020');
      expect(profile.description, 'desc');
      expect(profile.location, 'Paris');
      expect(profile.values, ['Quality']);
      expect(profile.contact, {'linkedin': 'test'});
    });
  });

  group('TechComponent', () {
    test('can be instantiated with required fields', () {
      const tech = TechComponent(
        name: 'Flutter',
        description: 'UI toolkit',
        logoAsset: 'assets/flutter.png',
        url: 'https://flutter.dev',
        features: ['Cross-platform'],
      );
      expect(tech.name, 'Flutter');
      expect(tech.description, 'UI toolkit');
      expect(tech.logoAsset, 'assets/flutter.png');
      expect(tech.url, 'https://flutter.dev');
      expect(tech.features, ['Cross-platform']);
    });
  });

  group('Platform', () {
    test('can be instantiated with required fields', () {
      const platform = Platform(
        name: 'Android',
        description: 'Native ARM',
        iconName: 'phone_android',
      );
      expect(platform.name, 'Android');
      expect(platform.description, 'Native ARM');
      expect(platform.iconName, 'phone_android');
    });
  });

  group('PerformanceMetric', () {
    test('can be instantiated with required fields', () {
      const metric = PerformanceMetric(
        headline: '60% faster',
        description: 'desc',
        sourceUrl: 'https://example.com',
        sourceLabel: 'Source',
      );
      expect(metric.headline, '60% faster');
      expect(metric.description, 'desc');
      expect(metric.sourceUrl, 'https://example.com');
      expect(metric.sourceLabel, 'Source');
    });
  });

  group('adsequorProfile', () {
    test('has correct name in both languages', () {
      expect(adsequorProfile(l10nEn).name, 'Adsequor');
      expect(adsequorProfile(l10nFr).name, 'Adsequor');
    });

    test('has founded year', () {
      expect(adsequorProfile(l10nEn).foundedYear, '2002');
    });

    test('has contact info as https addresses', () {
      final contact = adsequorProfile(l10nEn).contact;
      expect(contact['linkedin'], 'https://www.linkedin.com/in/hawkbee');
      expect(contact['github'], 'https://github.com/hawkbee1');
    });

    test('has values', () {
      expect(adsequorProfile(l10nEn).values, hasLength(5));
      expect(adsequorProfile(l10nFr).values, hasLength(5));
    });

    test('is written in the requested language', () {
      expect(adsequorProfile(l10nEn).location, 'Normandy, France');
      expect(adsequorProfile(l10nFr).location, 'Normandie, France');
      expect(
        adsequorProfile(l10nEn).tagline,
        'Scalable Applications with Open-Source Technologies',
      );
      expect(adsequorProfile(l10nFr).tagline, isNot(l10nEn.companyTagline));
    });
  });

  group('adsequorTechStack', () {
    test('has 3 components', () {
      expect(adsequorTechStack(l10nEn).length, 3);
    });

    test('contains Flutter, Dart and Appwrite under their own names', () {
      for (final l10n in [l10nEn, l10nFr]) {
        expect(adsequorTechStack(l10n).map((t) => t.name), [
          'Flutter',
          'Dart',
          'Appwrite',
        ]);
      }
    });

    test('each component has features', () {
      for (final tech in adsequorTechStack(l10nFr)) {
        expect(tech.features, hasLength(5));
        expect(tech.url, startsWith('https://'));
      }
    });
  });

  group('adsequorPlatforms', () {
    test('has 6 platforms', () {
      expect(adsequorPlatforms(l10nEn).length, 6);
    });

    test('each platform has a name and description', () {
      for (final platform in adsequorPlatforms(l10nFr)) {
        expect(platform.name, isNotEmpty);
        expect(platform.description, isNotEmpty);
        expect(platform.iconName, isNotEmpty);
      }
    });
  });

  group('adsequorMetrics', () {
    test('has 4 metrics', () {
      expect(adsequorMetrics(l10nEn).length, 4);
    });

    test('each metric has a source', () {
      for (final metric in adsequorMetrics(l10nFr)) {
        expect(metric.headline, isNotEmpty);
        expect(metric.sourceUrl, startsWith('https://'));
        expect(metric.sourceLabel, isNotEmpty);
      }
    });
  });
}
