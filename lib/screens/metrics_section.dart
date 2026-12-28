import 'package:flutter/material.dart';
import 'package:url_launcher/link.dart';
import 'package:adsequor_fr/l10n/gen/app_localizations.dart';
import 'package:adsequor_fr/models/company.dart';

/// Section that presents key performance / time-to-market metrics
/// with source links.
class MetricsSection extends StatelessWidget {
  /// Creates a [MetricsSection].
  const MetricsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final metrics = adsequorMetrics(l10n);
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
                l10n.metricsTitle,
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  color: Theme.of(context).colorScheme.onPrimary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                l10n.metricsSubtitle,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Theme.of(context).colorScheme.onPrimary.withAlpha(230),
                ),
              ),
            ],
          ),
        ),

        // Metrics grid
        Padding(
          padding: const EdgeInsets.all(32),
          child: LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth <= 800) {
                // One column: each card takes the height of its text, which
                // a fixed aspect ratio would cut on a phone.
                return Column(
                  spacing: 16,
                  children: [
                    for (final metric in metrics) _MetricCard(metric: metric),
                  ],
                );
              }
              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 1.8,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                itemCount: metrics.length,
                itemBuilder: (context, index) {
                  return _MetricCard(metric: metrics[index], fillHeight: true);
                },
              );
            },
          ),
        ),
      ],
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({required this.metric, this.fillHeight = false});

  final PerformanceMetric metric;

  /// Whether the card has a fixed height (in the grid) that the description
  /// stretches to fill.
  final bool fillHeight;

  @override
  Widget build(BuildContext context) {
    final description = Text(
      metric.description,
      style: Theme.of(context).textTheme.bodyMedium,
    );
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              metric.headline,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            const SizedBox(height: 12),
            if (fillHeight) Expanded(child: description) else description,
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerRight,
              child: Link(
                uri: Uri.parse(metric.sourceUrl),
                target: LinkTarget.blank,
                builder: (context, followLink) => TextButton.icon(
                  onPressed: followLink,
                  icon: const Icon(Icons.open_in_new, size: 14),
                  label: Text(
                    metric.sourceLabel,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      decoration: TextDecoration.underline,
                    ),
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
