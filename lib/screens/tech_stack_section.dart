import 'package:flutter/material.dart';
import 'package:url_launcher/link.dart';
import 'package:adsequor_fr/l10n/gen/app_localizations.dart';
import 'package:adsequor_fr/models/company.dart';

/// Section that presents the three pillars of the tech stack
/// (Flutter, Dart, Appwrite) with logos and feature lists.
class TechStackSection extends StatelessWidget {
  /// Creates a [TechStackSection].
  const TechStackSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final techStack = adsequorTechStack(l10n);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(32),
          color: Theme.of(context).colorScheme.primary,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.techStackTitle,
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  color: Theme.of(context).colorScheme.onPrimary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                l10n.techStackSubtitle,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Theme.of(context).colorScheme.onPrimary.withAlpha(230),
                ),
              ),
            ],
          ),
        ),

        // Tech stack image row
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
          child: Center(
            child: LayoutBuilder(
              builder: (context, constraints) {
                if (constraints.maxWidth > 700) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: techStack
                        .map(
                          (tech) => _TechLogo(
                            logoAsset: tech.logoAsset,
                            name: tech.name,
                            url: tech.url,
                          ),
                        )
                        .toList(),
                  );
                }
                return Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 24,
                  runSpacing: 24,
                  children: techStack
                      .map(
                        (tech) => _TechLogo(
                          logoAsset: tech.logoAsset,
                          name: tech.name,
                          url: tech.url,
                        ),
                      )
                      .toList(),
                );
              },
            ),
          ),
        ),

        // Tech component cards
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth > 900) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: techStack
                      .map(
                        (tech) => Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8.0,
                            ),
                            child: _TechCard(tech: tech),
                          ),
                        ),
                      )
                      .toList(),
                );
              }
              return Column(
                children: techStack
                    .map(
                      (tech) => Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: _TechCard(tech: tech),
                      ),
                    )
                    .toList(),
              );
            },
          ),
        ),

        const SizedBox(height: 32),
      ],
    );
  }
}

class _TechLogo extends StatelessWidget {
  const _TechLogo({
    required this.logoAsset,
    required this.name,
    required this.url,
  });

  final String logoAsset;
  final String name;
  final String url;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: AppLocalizations.of(context).techVisitWebsite(name),
      child: Link(
        uri: Uri.parse(url),
        target: LinkTarget.blank,
        builder: (context, followLink) => InkWell(
          onTap: followLink,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Image.asset(
              logoAsset,
              height: 60,
              errorBuilder: (context, error, stackTrace) => Text(
                name,
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _TechCard extends StatelessWidget {
  const _TechCard({required this.tech});

  final TechComponent tech;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              tech.name,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              tech.description,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            ...tech.features.map(
              (feature) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.check_circle,
                      color: Theme.of(context).colorScheme.primary,
                      size: 18,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        feature,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerRight,
              child: Link(
                uri: Uri.parse(tech.url),
                target: LinkTarget.blank,
                builder: (context, followLink) => TextButton.icon(
                  onPressed: followLink,
                  icon: const Icon(Icons.open_in_new, size: 16),
                  label: Text(
                    AppLocalizations.of(context).techLearnMore(tech.name),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
