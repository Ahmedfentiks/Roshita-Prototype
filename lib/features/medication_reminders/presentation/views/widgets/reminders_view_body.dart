import 'package:dartz/dartz.dart' show unit;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:roshita/core/functions/day_of.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/core/manager/load/load_cubit.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/widgets/app_card.dart';
import 'package:roshita/core/widgets/info_note.dart';
import 'package:roshita/core/widgets/load_state_view.dart';
import 'package:roshita/core/widgets/primary_button.dart';
import 'package:roshita/core/widgets/screen_header.dart';
import 'package:roshita/core/widgets/scrollable_content.dart';
import 'package:roshita/features/medication_reminders/domain/entities/reminder.dart';
import 'package:roshita/features/medication_reminders/domain/entities/reminder_pause.dart';
import 'package:roshita/features/medication_reminders/domain/usecases/save_reminder_use_case.dart';
import 'package:roshita/features/medication_reminders/domain/usecases/set_reminder_pause_use_case.dart';
import 'package:roshita/features/medication_reminders/presentation/views/helpers/reminder_labels.dart';
import 'package:roshita/features/medication_reminders/presentation/views/widgets/reminder_row.dart';
import 'package:roshita/features/medication_reminders/presentation/views/widgets/reminders_pause_card.dart';
import 'package:roshita/features/notifications/domain/repos/notification_preferences_repo/notification_preferences_repo.dart';

/// The content of [RemindersView].
class RemindersViewBody extends StatelessWidget {
  const RemindersViewBody({
    super.key,
    required this.save,
    required this.setPause,
    required this.preferences,
  });

  final SaveReminderUseCase save;
  final SetReminderPauseUseCase setPause;
  final NotificationPreferencesRepo preferences;

  Future<void> _toggle(
    BuildContext context,
    Reminder reminder,
    bool enabled,
  ) async {
    final l10n = context.l10n;
    String? note;
    final saved = await context.read<LoadCubit<List<Reminder>>>().perform(
      () async {
        final result = await save(reminder.copyWith(enabled: enabled));
        return result.map((permission) {
          note = enabled ? l10n.reminderPermissionNote(permission) : null;
          return unit;
        });
      },
    );
    if (!context.mounted) return;
    if (!saved) return context.showMessage(l10n.somethingWentWrong);
    if (note case final note?) context.showMessage(note);
  }

  Future<void> _open(BuildContext context, String path) async {
    await context.push(path);
    if (context.mounted) await context.read<LoadCubit<List<Reminder>>>().load();
  }

  /// Asks for the day the reminders ring again, and pauses them until then.
  Future<void> _pause(BuildContext context, ReminderPause pause) async {
    final today = dayOf(DateTime.now());
    DateTime later(int days) =>
        DateTime(today.year, today.month, today.day + days);
    final current = pause.resumeOn;
    final picked = await showDatePicker(
      context: context,
      helpText: context.l10n.pauseUntilHelp,
      initialDate: current != null && current.isAfter(today)
          ? current
          : later(7),
      firstDate: later(1),
      lastDate: later(ReminderPause.maxDays),
    );
    if (picked == null || !context.mounted) return;
    await _change(context, picked);
  }

  Future<void> _change(
    BuildContext context,
    DateTime? resumeOn, {
    String? done,
  }) async {
    final l10n = context.l10n;
    final cubit = context.read<LoadCubit<ReminderPause>>();
    final result = await setPause(resumeOn);
    await cubit.load();
    if (!context.mounted) return;
    result.fold(
      (failure) => context.showMessage(l10n.reminderFailureMessage(failure)),
      (_) {
        if (done != null) context.showMessage(done);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return BlocBuilder<LoadCubit<List<Reminder>>, LoadState<List<Reminder>>>(
      builder: (context, _) {
        final settings = preferences.read();
        final turnedOff = !settings.enabled || !settings.medicationReminders;
        return ScrollableContent(
          children: [
            ScreenHeader(
              title: l10n.reminders,
              onBack: () => context.popOrGo(AppRouter.homePath),
            ),
            const SizedBox(height: 40),
            if (turnedOff) ...[
              InfoNote(text: l10n.remindersTurnedOff),
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: TextButton(
                  onPressed: () =>
                      _open(context, AppRouter.notificationSettingsPath),
                  child: Text(l10n.openNotificationSettings),
                ),
              ),
              const SizedBox(height: 16),
            ],
            LoadStateView<List<Reminder>>(
              builder: (_, reminders) => reminders.isEmpty
                  ? InfoNote(text: l10n.noRemindersYet)
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        BlocBuilder<
                          LoadCubit<ReminderPause>,
                          LoadState<ReminderPause>
                        >(
                          builder: (context, state) =>
                              state is LoadSuccess<ReminderPause>
                              ? Padding(
                                  padding: const EdgeInsets.only(bottom: 16),
                                  child: RemindersPauseCard(
                                    pause: state.data,
                                    onPause: () => _pause(context, state.data),
                                    onResume: () => _change(
                                      context,
                                      null,
                                      done: l10n.remindersResumed,
                                    ),
                                  ),
                                )
                              : const SizedBox.shrink(),
                        ),
                        AppCard(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Column(
                            children: [
                              for (final (index, reminder)
                                  in reminders.indexed) ...[
                                if (index > 0)
                                  Divider(
                                    height: 1,
                                    color: context.colors.tintSoft,
                                  ),
                                ReminderRow(
                                  reminder: reminder,
                                  onTap: () => _open(
                                    context,
                                    AppRouter.reminderPath(reminder.id),
                                  ),
                                  onSchedule: () => _open(
                                    context,
                                    AppRouter.reminderSchedulePath(reminder.id),
                                  ),
                                  onChanged: (value) =>
                                      _toggle(context, reminder, value),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ],
                    ),
            ),
            const SizedBox(height: 40),
            PrimaryButton(
              label: l10n.addReminder,
              leadingIcon: Icons.add,
              onPressed: () => _open(context, AppRouter.newReminderPath),
            ),
          ],
        );
      },
    );
  }
}
