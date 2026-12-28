import 'package:adsequor_fr/l10n/gen/app_localizations.dart';
import 'package:adsequor_fr/providers/locale_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Small switch between English and French, shown next to the theme switch.
///
/// It shows the code of the other language ("FR" on the English site, "EN"
/// on the French one) and a tooltip written in that language.
class LanguageSwitcher extends ConsumerWidget {
  /// Creates a [LanguageSwitcher].
  const LanguageSwitcher({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final current = Localizations.localeOf(context);
    final target = current.languageCode == 'fr'
        ? const Locale('en')
        : const Locale('fr');
    final label = target.languageCode.toUpperCase();

    return IconButton(
      tooltip: AppLocalizations.of(context).languageSwitchTooltip,
      onPressed: () => ref.read(localeProvider.notifier).setLocale(target),
      icon: Text(
        label,
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
          fontWeight: FontWeight.bold,
          color: IconTheme.of(context).color,
        ),
      ),
    );
  }
}
