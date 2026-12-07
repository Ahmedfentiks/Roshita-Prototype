import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:roshita/core/functions/text_direction_of.dart';
import 'package:roshita/core/utils/assets_data.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/theme/status_colors.dart';
import 'package:roshita/core/widgets/app_card.dart';
import 'package:roshita/core/widgets/app_icon.dart';
import 'package:roshita/core/widgets/icon_badge.dart';
import 'package:roshita/core/widgets/primary_button.dart';
import 'package:roshita/core/widgets/scrollable_content.dart';
import 'package:roshita/core/widgets/status_chip.dart';
import 'package:roshita/features/medication_reminders/domain/entities/next_doses.dart';
import 'package:roshita/features/medication_reminders/domain/entities/reminder.dart';
import 'package:roshita/features/medication_reminders/presentation/views/helpers/reminder_labels.dart';

/// What [AlarmView] shows once the dose is taken: when this medicine is due
/// again, and when the others are.
class AlarmTakenBody extends StatelessWidget {
  const AlarmTakenBody({
    super.key,
    required this.reminder,
    required this.after,
    required this.onDone,
    this.skipped = false,
  });

  /// Null if it has been deleted meanwhile.
  final Reminder? reminder;
  final NextDoses after;
  final VoidCallback onDone;

  /// Whether the dose was left out on purpose, not taken.
  final bool skipped;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final reminder = this.reminder;
    final next = after.ofThis;
    final now = DateTime.now();

    return ScrollableContent(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const SizedBox(height: 48),
        Icon(
          skipped ? Icons.skip_next : Icons.check_circle,
          size: 96,
          color: context
              .statusColors(skipped ? StatusTone.minor : StatusTone.safe)
              .solid,
        ),
        const SizedBox(height: 16),
        Text(
          skipped ? l10n.doseSkippedTitle : l10n.doseTakenTitle,
          textAlign: TextAlign.center,
          style: Styles.mainTitleSemiBold.copyWith(color: colors.accent),
        ),
        if (reminder != null) ...[
          const SizedBox(height: 8),
          Text(
            [
              reminder.medication,
              if (reminder.dose.isNotEmpty) reminder.dose,
            ].join('  •  '),
            textAlign: TextAlign.center,
            textDirection: textDirectionOf(reminder.medication),
            style: Styles.paragraphMedium.copyWith(color: colors.textPrimary),
          ),
        ],
        const SizedBox(height: 24),
        AppCard(
          child: Row(
            children: [
              Icon(Icons.schedule, color: colors.accent),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      reminder == null
                          ? l10n.nextMedication
                          : l10n.nextDoseOf(reminder.medication),
                      style: Styles.smallParagraphRegular.copyWith(
                        color: colors.textMuted,
                      ),
                    ),
                    Text(
                      next == null
                          ? l10n.noMoreDoses
                          : context.formatDoseTime(next.at),
                      style:
                          (next == null
                                  ? Styles.smallParagraphRegular
                                  : Styles.paragraphMedium)
                              .copyWith(
                                color: next == null
                                    ? colors.textPrimary
                                    : colors.accent,
                              ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (reminder != null)
          TextButton(
            onPressed: () =>
                context.push(AppRouter.reminderSchedulePath(reminder.id)),
            child: Text(l10n.viewAllTimes),
          ),
        if (after.others.isNotEmpty) ...[
          const SizedBox(height: 16),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: Text(
              l10n.otherMedicines,
              style: Styles.subtitleSemiBold.copyWith(
                color: colors.textPrimary,
              ),
            ),
          ),
          const SizedBox(height: 8),
          for (final dose in after.others)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: AppCard(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                child: Row(
                  children: [
                    const IconBadge(
                      icon: AppIconData.svg(AssetsData.capsuleIcon),
                      size: 40,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            dose.reminder.medication,
                            textDirection: textDirectionOf(
                              dose.reminder.medication,
                            ),
                            style: Styles.smallParagraphSemiBold.copyWith(
                              color: colors.textPrimary,
                            ),
                          ),
                          if (dose.reminder.dose.isNotEmpty)
                            Text(
                              dose.reminder.dose,
                              style: Styles.caption.copyWith(
                                color: colors.textMuted,
                              ),
                            ),
                          Text(
                            context.formatDoseTime(dose.at),
                            style: Styles.smallParagraphSemiBold.copyWith(
                              color: colors.accent,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Due already, and not taken.
                    if (!dose.at.isAfter(now))
                      Padding(
                        padding: const EdgeInsetsDirectional.only(start: 8),
                        child: StatusChip(
                          label: l10n.dueNow,
                          tone: StatusTone.moderate,
                          icon: Icons.notifications_active_outlined,
                        ),
                      ),
                  ],
                ),
              ),
            ),
        ],
        const SizedBox(height: 32),
        SizedBox(
          width: double.infinity,
          child: PrimaryButton(label: l10n.doneLabel, onPressed: onDone),
        ),
      ],
    );
  }
}
