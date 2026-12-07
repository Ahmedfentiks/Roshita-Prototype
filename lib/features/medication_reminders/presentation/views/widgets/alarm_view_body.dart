import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/functions/text_direction_of.dart';
import 'package:roshita/core/widgets/primary_button.dart';
import 'package:roshita/core/widgets/scrollable_content.dart';
import 'package:roshita/core/widgets/secondary_button.dart';
import 'package:roshita/features/medication_reminders/domain/entities/alarm_event.dart';
import 'package:roshita/features/medication_reminders/domain/entities/next_doses.dart';
import 'package:roshita/features/medication_reminders/domain/entities/reminder.dart';
import 'package:roshita/features/medication_reminders/presentation/views/widgets/alarm_taken_view_body.dart';

/// The content of [AlarmView].
class AlarmViewBody extends StatelessWidget {
  const AlarmViewBody({
    super.key,
    required this.event,
    required this.reminder,
    required this.busy,
    required this.after,
    required this.skipped,
    required this.onTaken,
    required this.onSnooze,
    required this.onSkip,
    required this.onDismiss,
    required this.onDone,
  });

  final AlarmEvent event;

  /// Null until it has been read.
  final Reminder? reminder;

  /// Whether an answer is being carried out.
  final bool busy;

  /// What comes next, once the dose is taken or skipped. Null while it rings.
  final NextDoses? after;

  /// Whether the dose [after] it was answered was skipped, not taken.
  final bool skipped;
  final VoidCallback onTaken;
  final VoidCallback onSnooze;
  final VoidCallback onSkip;
  final VoidCallback onDismiss;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final reminder = this.reminder;
    final minutes = event.minutes;
    final after = this.after;
    if (after != null) {
      return AlarmTakenBody(
        reminder: reminder,
        after: after,
        skipped: skipped,
        onDone: onDone,
      );
    }

    return ScrollableContent(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const SizedBox(height: 48),
        Icon(Icons.alarm, size: 96, color: colors.accent),
        const SizedBox(height: 16),
        if (minutes != null)
          Text(
            context.formatTime(
              DateTime(2026, 1, 1, minutes ~/ 60, minutes % 60),
            ),
            style: Styles.mainTitleSemiBold.copyWith(color: colors.accent),
          ),
        const SizedBox(height: 8),
        Text(
          l10n.reminderNotificationTitle,
          textAlign: TextAlign.center,
          style: Styles.subtitleMedium.copyWith(color: colors.textPrimary),
        ),
        const SizedBox(height: 24),
        if (reminder != null) ...[
          Text(
            reminder.medication,
            textAlign: TextAlign.center,
            textDirection: textDirectionOf(reminder.medication),
            style: Styles.titleSemiBold.copyWith(color: colors.textPrimary),
          ),
          if (reminder.dose.isNotEmpty)
            Text(
              reminder.dose,
              textAlign: TextAlign.center,
              textDirection: textDirectionOf(reminder.dose),
              style: Styles.paragraphRegular.copyWith(color: colors.textMuted),
            ),
        ],
        const SizedBox(height: 48),
        SizedBox(
          width: double.infinity,
          child: PrimaryButton(
            label: l10n.markTaken,
            leadingIcon: Icons.check,
            isLoading: busy,
            onPressed: onTaken,
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: SecondaryButton(
            label: l10n.snoozeLabel,
            leadingIcon: Icons.snooze,
            onPressed: onSnooze,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 8,
          children: [
            TextButton(onPressed: onSkip, child: Text(l10n.skipDose)),
            TextButton(onPressed: onDismiss, child: Text(l10n.dismissAlarm)),
          ],
        ),
      ],
    );
  }
}
