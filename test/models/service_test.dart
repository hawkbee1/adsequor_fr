import 'package:flutter_test/flutter_test.dart';
import 'package:adsequor_fr/models/service.dart';

import '../helpers/test_helper.dart';

void main() {
  group('Service', () {
    test('can be instantiated with required fields', () {
      const service = Service(
        id: 'test_id',
        title: 'Test Service',
        description: 'A test service',
        imageUrl: 'assets/test.png',
        features: ['Feature 1', 'Feature 2'],
      );
      expect(service.id, 'test_id');
      expect(service.title, 'Test Service');
      expect(service.description, 'A test service');
      expect(service.imageUrl, 'assets/test.png');
      expect(service.features, ['Feature 1', 'Feature 2']);
    });
  });

  group('adsequorServices', () {
    test('has 3 services', () {
      expect(adsequorServices(l10nEn).length, 3);
    });

    test('each service has an id and features', () {
      for (final service in adsequorServices(l10nFr)) {
        expect(service.id, isNotEmpty);
        expect(service.title, isNotEmpty);
        expect(service.description, isNotEmpty);
        expect(service.features, hasLength(6));
      }
    });

    test('keeps the same ids in every language', () {
      for (final l10n in [l10nEn, l10nFr]) {
        expect(adsequorServices(l10n).map((s) => s.id), [
          'app_development',
          'backend_platform',
          'consulting',
        ]);
      }
    });

    test('is written in the requested language', () {
      expect(adsequorServices(l10nEn).first.title, 'Application Development');
      expect(
        adsequorServices(l10nFr).first.title,
        'Développement d’applications',
      );
    });
  });
}
