import 'package:adsequor_fr/l10n/gen/app_localizations.dart';

/// Represents a service offered by Adsequor.
class Service {
  /// Unique identifier.
  final String id;

  /// Display title.
  final String title;

  /// Short description of the service.
  final String description;

  /// Asset path for a representative image.
  final String imageUrl;

  /// Key features / bullet points.
  final List<String> features;

  /// Creates a [Service].
  const Service({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.features,
  });
}

/// Services offered by Adsequor, in the language of [l10n].
List<Service> adsequorServices(AppLocalizations l10n) => [
  Service(
    id: 'app_development',
    title: l10n.serviceAppTitle,
    description: l10n.serviceAppDescription,
    imageUrl: 'assets/flutter_logo.png',
    features: [
      l10n.serviceAppFeature1,
      l10n.serviceAppFeature2,
      l10n.serviceAppFeature3,
      l10n.serviceAppFeature4,
      l10n.serviceAppFeature5,
      l10n.serviceAppFeature6,
    ],
  ),
  Service(
    id: 'backend_platform',
    title: l10n.serviceBackendTitle,
    description: l10n.serviceBackendDescription,
    imageUrl: 'assets/appwrite_logo.png',
    features: [
      l10n.serviceBackendFeature1,
      l10n.serviceBackendFeature2,
      l10n.serviceBackendFeature3,
      l10n.serviceBackendFeature4,
      l10n.serviceBackendFeature5,
      l10n.serviceBackendFeature6,
    ],
  ),
  Service(
    id: 'consulting',
    title: l10n.serviceConsultingTitle,
    description: l10n.serviceConsultingDescription,
    imageUrl: 'assets/dart_logo.png',
    features: [
      l10n.serviceConsultingFeature1,
      l10n.serviceConsultingFeature2,
      l10n.serviceConsultingFeature3,
      l10n.serviceConsultingFeature4,
      l10n.serviceConsultingFeature5,
      l10n.serviceConsultingFeature6,
    ],
  ),
];
