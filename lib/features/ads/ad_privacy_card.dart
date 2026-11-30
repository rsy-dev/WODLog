import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/generated/app_localizations.dart';
import 'ad_privacy.dart';

/// An optional neutral screen: no preselection, DOB, reward, or feature lock.
class AdPrivacyCard extends ConsumerWidget {
  const AdPrivacyCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.watch(adPrivacyProvider);
    final l10n = AppLocalizations.of(context)!;
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) => Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.adAgeTitle,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              if (controller.age == AgeRange.unknown) ...[
                Text(l10n.adAgeDescription),
                for (final (age, label) in [
                  (AgeRange.under18, l10n.adAgeUnder18),
                  (AgeRange.adult, l10n.adAgeAdult),
                  (AgeRange.declined, l10n.adAgeDeclined),
                ])
                  OutlinedButton(
                    onPressed: () => controller.selectAge(age),
                    child: Text(label),
                  ),
              ] else
                Text(l10n.adAgeRecorded),
              if (controller.busy) const LinearProgressIndicator(),
              if (controller.failed) ...[
                Text(l10n.adPrivacyFailure),
                TextButton(
                  onPressed: controller.busy ? null : controller.refresh,
                  child: Text(l10n.adPrivacyRetry),
                ),
              ],
              if (controller.age == AgeRange.adult &&
                  controller.privacyOptionsRequired)
                TextButton(
                  onPressed: controller.busy
                      ? null
                      : () => controller.refresh(showOptions: true),
                  child: Text(l10n.adPrivacyOptions),
                ),
              if (controller.ready)
                TextButton(
                  onPressed: controller.stop,
                  child: Text(l10n.adStopSession),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
