import 'package:flutter/material.dart';
import 'package:adsequor_fr/l10n/gen/app_localizations.dart';
import 'package:adsequor_fr/models/company.dart';
import 'package:url_launcher/link.dart';

/// Footer with company info, social links and copyright.
class AppFooter extends StatelessWidget {
  /// Creates an [AppFooter].
  const AppFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final profile = adsequorProfile(l10n);
    return Container(
      color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
      padding: const EdgeInsets.all(32.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    profile.name,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(profile.location),
                  const SizedBox(height: 4),
                  Text(l10n.companyFounded(profile.foundedYear)),
                ],
              ),
              Row(
                children: [
                  _buildSocialButton(
                    context: context,
                    icon: const ImageIcon(
                      AssetImage('assets/linkedin_logo.png'),
                    ),
                    tooltip: 'LinkedIn',
                    url: profile.contact['linkedin']!,
                  ),
                  _buildSocialButton(
                    context: context,
                    icon: const ImageIcon(AssetImage('assets/github_logo.png')),
                    tooltip: 'GitHub',
                    url: profile.contact['github']!,
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 24),
          const Divider(),
          const SizedBox(height: 24),
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                l10n.footerCopyright('${DateTime.now().year}', profile.name),
                style: Theme.of(context).textTheme.bodySmall,
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    'assets/built_with_flutter.png',
                    height: 24,
                    errorBuilder: (context, error, stackTrace) =>
                        const SizedBox.shrink(),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    l10n.footerBuiltWithFlutter,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSocialButton({
    required BuildContext context,
    required Widget icon,
    required String tooltip,
    required String url,
  }) {
    return Container(
      margin: const EdgeInsets.only(left: 12),
      child: Link(
        uri: Uri.parse(url),
        target: LinkTarget.blank,
        builder: (context, followLink) => IconButton(
          onPressed: followLink,
          icon: icon,
          tooltip: tooltip,
          style: IconButton.styleFrom(
            backgroundColor: Theme.of(
              context,
            ).colorScheme.primary.withValues(alpha: 0.1),
            foregroundColor: Theme.of(context).colorScheme.primary,
          ),
        ),
      ),
    );
  }
}
