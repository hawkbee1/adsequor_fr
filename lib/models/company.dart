import 'package:adsequor_fr/l10n/gen/app_localizations.dart';

/// Represents the company profile information.
class CompanyProfile {
  /// The company name.
  final String name;

  /// Short tagline summarising the company's mission.
  final String tagline;

  /// Year the company was founded.
  final String foundedYear;

  /// A longer text describing the company.
  final String description;

  /// Physical location of the company.
  final String location;

  /// Core values of the company.
  final List<String> values;

  /// Contact links (e.g. linkedin, github), as full `https://` addresses.
  final Map<String, String> contact;

  /// Creates a [CompanyProfile].
  const CompanyProfile({
    required this.name,
    required this.tagline,
    required this.foundedYear,
    required this.description,
    required this.location,
    required this.values,
    required this.contact,
  });
}

/// A component of the technical offer (e.g. Flutter, Appwrite, Dart).
class TechComponent {
  /// Display name.
  final String name;

  /// Short description of the technology.
  final String description;

  /// Asset path for the logo image.
  final String logoAsset;

  /// External URL for more information.
  final String url;

  /// Key features / bullet points.
  final List<String> features;

  /// Creates a [TechComponent].
  const TechComponent({
    required this.name,
    required this.description,
    required this.logoAsset,
    required this.url,
    required this.features,
  });
}

/// A supported deployment platform (e.g. Android, Web, Linux).
class Platform {
  /// Display name.
  final String name;

  /// Short description of the platform support.
  final String description;

  /// Material icon name.
  final String iconName;

  /// Creates a [Platform].
  const Platform({
    required this.name,
    required this.description,
    required this.iconName,
  });
}

/// A metric with a source link for credibility.
class PerformanceMetric {
  /// The metric headline (e.g. "60% faster development").
  final String headline;

  /// Longer explanatory text.
  final String description;

  /// URL to the source article/study.
  final String sourceUrl;

  /// Short label for the source.
  final String sourceLabel;

  /// Creates a [PerformanceMetric].
  const PerformanceMetric({
    required this.headline,
    required this.description,
    required this.sourceUrl,
    required this.sourceLabel,
  });
}

/// The company name, the same in every language.
const String adsequorName = 'Adsequor';

/// Where the contact links lead.
///
/// LinkedIn uses its canonical `www.` address: phones hand it straight to the
/// LinkedIn app instead of following a redirect first.
const Map<String, String> adsequorContact = {
  'linkedin': 'https://www.linkedin.com/in/hawkbee',
  'github': 'https://github.com/hawkbee1',
};

/// The Adsequor company profile, in the language of [l10n].
CompanyProfile adsequorProfile(AppLocalizations l10n) => CompanyProfile(
  name: adsequorName,
  tagline: l10n.companyTagline,
  foundedYear: '2002',
  description: l10n.companyDescription,
  location: l10n.companyLocation,
  values: [
    l10n.companyValueOpenSource,
    l10n.companyValueScalability,
    l10n.companyValueMultiPlatform,
    l10n.companyValuePerformance,
    l10n.companyValueOwnership,
  ],
  contact: adsequorContact,
);

/// The three pillars of the Adsequor tech stack, in the language of [l10n].
List<TechComponent> adsequorTechStack(AppLocalizations l10n) => [
  TechComponent(
    name: 'Flutter',
    description: l10n.flutterDescription,
    logoAsset: 'assets/flutter_logo.png',
    url: 'https://flutter.dev/',
    features: [
      l10n.flutterFeature1,
      l10n.flutterFeature2,
      l10n.flutterFeature3,
      l10n.flutterFeature4,
      l10n.flutterFeature5,
    ],
  ),
  TechComponent(
    name: 'Dart',
    description: l10n.dartDescription,
    logoAsset: 'assets/dart_logo.png',
    url: 'https://dart.dev/',
    features: [
      l10n.dartFeature1,
      l10n.dartFeature2,
      l10n.dartFeature3,
      l10n.dartFeature4,
      l10n.dartFeature5,
    ],
  ),
  TechComponent(
    name: 'Appwrite',
    description: l10n.appwriteDescription,
    logoAsset: 'assets/appwrite_logo.png',
    url: 'https://appwrite.io/',
    features: [
      l10n.appwriteFeature1,
      l10n.appwriteFeature2,
      l10n.appwriteFeature3,
      l10n.appwriteFeature4,
      l10n.appwriteFeature5,
    ],
  ),
];

/// Supported deployment platforms, in the language of [l10n].
List<Platform> adsequorPlatforms(AppLocalizations l10n) => [
  Platform(
    name: l10n.platformMobileName,
    description: l10n.platformMobileDescription,
    iconName: 'phone_android',
  ),
  Platform(
    name: l10n.platformWebName,
    description: l10n.platformWebDescription,
    iconName: 'web',
  ),
  Platform(
    name: 'macOS',
    description: l10n.platformMacosDescription,
    iconName: 'desktop_mac',
  ),
  Platform(
    name: 'Windows',
    description: l10n.platformWindowsDescription,
    iconName: 'desktop_windows',
  ),
  Platform(
    name: 'Linux',
    description: l10n.platformLinuxDescription,
    iconName: 'computer',
  ),
  Platform(
    name: l10n.platformServerName,
    description: l10n.platformServerDescription,
    iconName: 'dns',
  ),
];

/// Performance metrics with source references, in the language of [l10n].
List<PerformanceMetric> adsequorMetrics(AppLocalizations l10n) => [
  PerformanceMetric(
    headline: l10n.metricDevKindHeadline,
    description: l10n.metricDevKindDescription,
    sourceUrl: 'https://appwrite.io/blog/post/customer-story-storealert',
    sourceLabel: l10n.metricDevKindSource,
  ),
  PerformanceMetric(
    headline: l10n.metricSurfHeadline,
    description: l10n.metricSurfDescription,
    sourceUrl: 'https://surf.dev/flutter-vs-native/',
    sourceLabel: l10n.metricSurfSource,
  ),
  PerformanceMetric(
    headline: l10n.metricKCollectHeadline,
    description: l10n.metricKCollectDescription,
    sourceUrl: 'https://appwrite.io/',
    sourceLabel: l10n.metricAppwriteHomepageSource,
  ),
  PerformanceMetric(
    headline: l10n.metricOperationsHeadline,
    description: l10n.metricOperationsDescription,
    sourceUrl: 'https://appwrite.io/',
    sourceLabel: l10n.metricAppwriteHomepageSource,
  ),
];
