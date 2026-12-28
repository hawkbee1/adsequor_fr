import 'package:adsequor_fr/l10n/gen/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/link.dart';

/// Booking page opened by every "Schedule Now" button.
final Uri calendlyUrl = Uri.parse(
  'https://calendly.com/romuald-barbe/prendre-un-the',
);

/// Button that opens the booking page in a new tab (or the browser app).
///
/// It is a [Link]: on the web the page holds a real `<a>` under the button,
/// so phone browsers open it like any link, with no pop-up blocker involved.
class ScheduleNow extends StatelessWidget {
  const ScheduleNow({super.key});

  @override
  Widget build(BuildContext context) {
    return Link(
      uri: calendlyUrl,
      target: LinkTarget.blank,
      builder: (context, followLink) => ElevatedButton.icon(
        onPressed: followLink,
        icon: const Icon(Icons.event_available),
        label: Text(AppLocalizations.of(context).scheduleNow),
        style: ElevatedButton.styleFrom(
          backgroundColor: Theme.of(context).colorScheme.secondary,
          foregroundColor:
              Theme.of(context).colorScheme.secondary
                      .withValues(alpha: 0.1)
                      .computeLuminance() >
                  0.5
              ? Colors.black
              : Colors.white,
        ),
      ),
    );
  }
}
