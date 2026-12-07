import 'package:flutter/material.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/widgets/app_card.dart';
import 'package:roshita/features/medication_reminders/domain/entities/reminder_pause.dart';

/// Pauses every reminder until a day, or shows that they are paused. Tapping it
/// chooses the day; while paused it also offers to resume at once.
class RemindersPauseCard extends StatelessWidget {
  const RemindersPauseCard({
    super.key,
    required this.pause,
    required this.onPause,
    required this.onResume,
  });

  final ReminderPause pause;

  /// Asks for the day reminders ring again.
  final VoidCallback onPause;
  final VoidCallback onResume;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    // A day that has passed is no pause.
    final resumeOn = pause.pausedOn(DateTime.now()) ? pause.resumeOn : null;

    return AppCard(
      onTap: onPause,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Icon(
            resumeOn == null ? Icons.pause_circle_outline : Icons.pause_circle,
            color: colors.accent,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  resumeOn == null ? l10n.pauseReminders : l10n.remindersPaused,
                  style: Styles.paragraphMedium.copyWith(color: colors.accent),
                ),
                Text(
                  resumeOn == null
                      ? l10n.pauseRemindersNote
                      : l10n.remindersResumeOn(context.formatDate(resumeOn)),
                  style: Styles.smallParagraphRegular.copyWith(
                    color: colors.textMuted,
                  ),
                ),
              ],
            ),
          ),
          if (resumeOn != null)
            TextButton(onPressed: onResume, child: Text(l10n.resumeNow)),
        ],
      ),
    );
  }
}
