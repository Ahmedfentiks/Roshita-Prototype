import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/manager/load/load_cubit.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/widgets/info_note.dart';
import 'package:roshita/core/widgets/load_state_view.dart';
import 'package:roshita/core/widgets/screen_header.dart';
import 'package:roshita/core/widgets/scrollable_content.dart';
import 'package:roshita/features/medication_reminders/domain/entities/next_doses.dart';
import 'package:roshita/features/medication_reminders/presentation/views/widgets/schedule_day_card.dart';
import 'package:roshita/features/medication_reminders/presentation/views/widgets/schedule_summary_card.dart';

/// The content of [ReminderScheduleView].
class ReminderScheduleViewBody extends StatelessWidget {
  const ReminderScheduleViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ScrollableContent(
      onRefresh: context.read<LoadCubit<ReminderSchedule>>().load,
      children: [
        ScreenHeader(
          title: l10n.reminderSchedule,
          onBack: () => context.popOrGo(AppRouter.remindersPath),
        ),
        const SizedBox(height: 16),
        LoadStateView<ReminderSchedule>(
          builder: (context, schedule) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ScheduleSummaryCard(reminder: schedule.reminder),
              const SizedBox(height: 16),
              if (!schedule.reminder.enabled) ...[
                InfoNote(text: l10n.scheduleTurnedOff),
                const SizedBox(height: 12),
              ],
              if (schedule.resumesOn case final resumesOn?) ...[
                InfoNote(
                  text: l10n.remindersPausedUntil(
                    context.formatDate(resumesOn),
                  ),
                ),
                const SizedBox(height: 12),
              ],
              if (schedule.reminder.times.isEmpty)
                InfoNote(text: l10n.scheduleNoTimes),
              for (final day in schedule.days)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: ScheduleDayCard(day: day),
                ),
              if (schedule.hasMore)
                Text(
                  l10n.scheduleShowing(ReminderSchedule.shownDays),
                  textAlign: TextAlign.center,
                  style: Styles.caption.copyWith(
                    color: context.colors.textMuted,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
