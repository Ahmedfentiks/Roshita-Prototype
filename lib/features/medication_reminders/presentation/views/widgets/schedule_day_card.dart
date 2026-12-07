import 'package:flutter/material.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/theme/status_colors.dart';
import 'package:roshita/core/widgets/app_card.dart';
import 'package:roshita/core/widgets/status_chip.dart';
import 'package:roshita/features/medication_reminders/domain/entities/next_doses.dart';
import 'package:roshita/features/medication_reminders/domain/entities/reminder.dart';
import 'package:roshita/features/medication_reminders/presentation/views/helpers/reminder_labels.dart';

/// One day of a schedule: each time, and where it stands.
class ScheduleDayCard extends StatelessWidget {
  const ScheduleDayCard({super.key, required this.day});

  final ScheduleDay day;

  /// Taken, passed without being taken, or still to come.
  StatusChip _status(BuildContext context, ScheduledDose dose, DateTime now) {
    final l10n = context.l10n;
    if (dose.taken) {
      return StatusChip(
        label: l10n.taken,
        tone: StatusTone.safe,
        icon: Icons.check_circle_outline,
      );
    }
    if (dose.skipped) {
      return StatusChip(
        label: l10n.doseSkippedStatus,
        tone: StatusTone.minor,
        icon: Icons.skip_next,
      );
    }
    if (!dose.at.isAfter(now)) {
      return StatusChip(
        label: l10n.doseNotTaken,
        tone: StatusTone.moderate,
        icon: Icons.error_outline,
      );
    }
    return StatusChip(
      label: l10n.doseUpcoming,
      tone: StatusTone.minor,
      icon: Icons.schedule,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final now = DateTime.now();
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            context.formatDayHeading(day.day),
            style: Styles.paragraphMedium.copyWith(color: colors.accent),
          ),
          for (final dose in day.doses)
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Row(
                children: [
                  Icon(Icons.schedule, size: 20, color: colors.accent),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      context.formatMinutes(dose.minutes),
                      style: Styles.paragraphMedium.copyWith(
                        color: colors.textPrimary,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Flexible(child: _status(context, dose, now)),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
