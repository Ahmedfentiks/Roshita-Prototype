import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/assets_data.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/functions/text_direction_of.dart';
import 'package:roshita/core/widgets/app_icon.dart';
import 'package:roshita/core/widgets/app_switch.dart';
import 'package:roshita/core/widgets/icon_badge.dart';
import 'package:roshita/features/medication_reminders/domain/entities/reminder.dart';
import 'package:roshita/features/medication_reminders/presentation/views/helpers/reminder_labels.dart';

class ReminderRow extends StatelessWidget {
  const ReminderRow({
    super.key,
    required this.reminder,
    required this.onChanged,
    this.onTap,
    this.onSchedule,
  });

  final Reminder reminder;
  final ValueChanged<bool> onChanged;
  final VoidCallback? onTap;

  /// Opens all the times of the medicine.
  final VoidCallback? onSchedule;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    // Each time keeps its bullet, so a line that wraps never starts with one.
    final times = [
      for (final (index, minutes) in reminder.times.indexed)
        index == reminder.times.length - 1
            ? context.formatMinutes(minutes)
            : '${context.formatMinutes(minutes)}  •',
    ];
    final period = reminder.period;
    final hasEnded = reminder.hasEndedBy(DateTime.now());

    return MergeSemantics(
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const IconBadge(
                icon: AppIconData.svg(AssetsData.capsuleIcon),
                size: 40,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      reminder.medication,
                      textDirection: textDirectionOf(reminder.medication),
                      style: Styles.paragraphMedium.copyWith(
                        color: colors.accent,
                      ),
                    ),
                    Text(
                      context.l10n.reminderSummary(reminder),
                      style: Styles.smallParagraphRegular.copyWith(
                        color: colors.textMuted,
                      ),
                    ),
                    if (period != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: Text(
                          hasEnded
                              ? context.l10n.reminderEnded(
                                  context.formatDate(period.end),
                                )
                              : context.formatPeriod(period),
                          style: Styles.smallParagraphRegular.copyWith(
                            color: hasEnded
                                ? colors.errorText
                                : colors.textMuted,
                          ),
                        ),
                      ),
                    if (times.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 6),
                        child: Row(
                          children: [
                            Icon(
                              reminder.ringsAsAlarm
                                  ? Icons.alarm
                                  : Icons.notifications_none,
                              size: 18,
                              color: colors.accent,
                              semanticLabel: reminder.ringsAsAlarm
                                  ? context.l10n.ringAsAlarm
                                  : null,
                            ),
                            const SizedBox(width: 6),
                            Flexible(
                              child: Wrap(
                                spacing: 8,
                                children: [
                                  for (final time in times)
                                    Text(
                                      time,
                                      style: Styles.paragraphMedium.copyWith(
                                        color: colors.accent,
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              if (onSchedule != null)
                IconButton(
                  tooltip: context.l10n.viewSchedule,
                  onPressed: onSchedule,
                  icon: Icon(
                    Icons.calendar_month_outlined,
                    size: 22,
                    color: colors.accent,
                  ),
                ),
              AppSwitch(value: reminder.enabled, onChanged: onChanged),
            ],
          ),
        ),
      ),
    );
  }
}
