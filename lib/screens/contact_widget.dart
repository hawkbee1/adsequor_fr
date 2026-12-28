import 'package:flutter/material.dart';
import 'package:adsequor_fr/l10n/gen/app_localizations.dart';
import 'package:adsequor_fr/models/company.dart';
import 'package:url_launcher/link.dart';

/// Contact section with links to LinkedIn, GitHub and a location map.
class ContactWidget extends StatelessWidget {
  /// Creates a [ContactWidget].
  const ContactWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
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
                l10n.contactTitle,
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  color: Theme.of(context).colorScheme.onPrimary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                l10n.contactSubtitle,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Theme.of(context).colorScheme.onPrimary.withAlpha(230),
                ),
              ),
            ],
          ),
        ),

        // Contact info
        Padding(
          padding: const EdgeInsets.all(32),
          child: _buildContactInfo(context, l10n),
        ),
      ],
    );
  }

  Widget _buildContactInfo(BuildContext context, AppLocalizations l10n) {
    final profile = adsequorProfile(l10n);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.contactGetInTouch,
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
        const SizedBox(height: 16),
        Text(l10n.contactIntro, style: Theme.of(context).textTheme.bodyLarge),
        const SizedBox(height: 32),

        // Location: Google's cross-platform Maps URL, which phones open in
        // the Maps app when it is installed.
        _ContactMethod(
          icon: Icons.location_on_outlined,
          title: l10n.contactLocation,
          value: profile.location,
          url: Uri.https('www.google.com', '/maps/search/', {
            'api': '1',
            'query': profile.location,
          }),
        ),

        // LinkedIn
        _ContactMethod(
          icon: Icons.link,
          title: 'LinkedIn',
          value: _shortAddress(profile.contact['linkedin']!),
          url: Uri.parse(profile.contact['linkedin']!),
        ),

        // GitHub
        _ContactMethod(
          icon: Icons.code,
          title: 'GitHub',
          value: _shortAddress(profile.contact['github']!),
          url: Uri.parse(profile.contact['github']!),
        ),
      ],
    );
  }

  /// "https://www.linkedin.com/in/x" -> "linkedin.com/in/x".
  static String _shortAddress(String url) =>
      url.replaceFirst(RegExp(r'^https://(www\.)?'), '');
}

class _ContactMethod extends StatelessWidget {
  const _ContactMethod({
    required this.icon,
    required this.title,
    required this.value,
    required this.url,
  });

  final IconData icon;
  final String title;
  final String value;
  final Uri url;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24.0),
      child: Link(
        uri: url,
        target: LinkTarget.blank,
        builder: (context, followLink) => InkWell(
          onTap: followLink,
          borderRadius: BorderRadius.circular(8),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Theme.of(
                      context,
                    ).colorScheme.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    icon,
                    color: Theme.of(context).colorScheme.primary,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        value,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).colorScheme.primary,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
