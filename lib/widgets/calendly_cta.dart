import 'package:adsequor_fr/l10n/gen/app_localizations.dart';
import 'package:adsequor_fr/widgets/schedule_now.dart';
import 'package:flutter/material.dart';

class CalendlyCta extends StatelessWidget {
  /// Title; defaults to "Schedule an Appointment" in the language shown.
  final String? title;

  /// Description; defaults to a generic invitation in the language shown.
  final String? description;
  final IconData icon;

  const CalendlyCta({
    super.key,
    this.title,
    this.description,
    this.icon = Icons.calendar_month,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final bgColor = Theme.of(
      context,
    ).colorScheme.secondary.withValues(alpha: 0.1);
    final txtColor = Theme.of(context).colorScheme.secondary;

    return Container(
      padding: const EdgeInsets.all(24),
      margin: const EdgeInsets.symmetric(vertical: 24),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: txtColor, size: 32),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  title ?? l10n.ctaDefaultTitle,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: txtColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            description ?? l10n.ctaDefaultDescription,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 24),
          Align(alignment: Alignment.centerRight, child: ScheduleNow()),
        ],
      ),
    );
  }
}
