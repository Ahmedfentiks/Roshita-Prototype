import 'package:flutter/material.dart';
import 'package:roshita/core/functions/text_direction_of.dart';
import 'package:roshita/core/utils/assets_data.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/widgets/app_card.dart';
import 'package:roshita/core/widgets/app_icon.dart';
import 'package:roshita/core/widgets/icon_badge.dart';
import 'package:roshita/features/medication_reminders/domain/entities/reminder.dart';
import 'package:roshita/features/medication_reminders/presentation/views/helpers/reminder_labels.dart';

/// The medicine of a schedule, and how often it is taken.
class ScheduleSummaryCard extends StatelessWidget {
  const ScheduleSummaryCard({super.key, required this.reminder});

  final Reminder reminder;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final period = reminder.period;

    Widget line(IconData icon, String text) => Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Row(
        children: [
          Icon(icon, size: 18, color: colors.accent),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: Styles.smallParagraphRegular.copyWith(
                color: colors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );

    return AppCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const IconBadge(
            icon: AppIconData.svg(AssetsData.capsuleIcon),
            size: 44,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  reminder.medication,
                  textDirection: textDirectionOf(reminder.medication),
                  style: Styles.paragraphMedium.copyWith(color: colors.accent),
                ),
                if (reminder.dose.isNotEmpty)
                  Text(
                    reminder.dose,
                    style: Styles.smallParagraphRegular.copyWith(
                      color: colors.textMuted,
                    ),
                  ),
                line(
                  Icons.event_repeat,
                  period == null
                      ? l10n.everyDay
                      : '${context.formatPeriod(period)}  •  '
                            '${l10n.dayCount(period.days)}',
                ),
                line(
                  Icons.schedule,
                  reminder.times.isEmpty
                      ? l10n.asNeeded
                      : l10n.timesDaily(reminder.timesPerDay),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
