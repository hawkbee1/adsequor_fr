import 'package:flutter/material.dart';
import 'package:adsequor_fr/l10n/gen/app_localizations.dart';
import 'package:adsequor_fr/models/company.dart';
import 'package:adsequor_fr/screens/tech_stack_section.dart';
import 'package:adsequor_fr/screens/platforms_section.dart';
import 'package:adsequor_fr/screens/metrics_section.dart';
import 'package:adsequor_fr/screens/services_widget.dart';
import 'package:adsequor_fr/screens/contact_widget.dart';
import 'package:adsequor_fr/widgets/app_nav_bar.dart';
import 'package:adsequor_fr/widgets/app_footer.dart';
import 'package:adsequor_fr/widgets/hero_banner.dart';
import 'package:adsequor_fr/widgets/calendly_cta.dart';

/// The single-page layout that presents the Adsequor company website.
class OnePageScreen extends StatelessWidget {
  /// Creates a [OnePageScreen].
  const OnePageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final profile = adsequorProfile(l10n);
    return Scaffold(
      appBar: const AppNavBar(currentPage: 'home'),
      body: SelectionArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Hero Banner
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: HeroBanner(
                  title: profile.name,
                  subtitle: profile.tagline,
                  description: profile.description,
                ),
              ),

              // Tech Stack Section
              const TechStackSection(),

              // Platforms Section
              const PlatformsSection(),

              // First CTA
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32.0),
                child: CalendlyCta(
                  title: l10n.ctaStackTitle,
                  description: l10n.ctaStackDescription,
                ),
              ),

              // Services Section
              const ServicesWidget(),

              // Metrics Section
              const MetricsSection(),

              // Second CTA
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32.0),
                child: CalendlyCta(
                  title: l10n.ctaProjectTitle,
                  description: l10n.ctaProjectDescription,
                  icon: Icons.emoji_food_beverage,
                ),
              ),

              // Contact Section
              const ContactWidget(),

              // Footer
              const AppFooter(),
            ],
          ),
        ),
      ),
    );
  }
}
