import 'package:roshita/features/medication_reminders/domain/repos/reminder_scheduler/reminder_scheduler.dart';
import 'package:roshita/features/medication_reminders/domain/repos/reminders_repo/reminders_repo.dart';
import 'package:roshita/features/notifications/domain/repos/notification_preferences_repo/notification_preferences_repo.dart';

/// Brings the scheduled notifications in line with the saved reminders, the
/// pause and the notification settings. It runs after every change, when the
/// app starts and when someone logs in or out.
class SyncRemindersUseCase {
  const SyncRemindersUseCase({
    required this.remindersRepo,
    required this.reminderScheduler,
    required this.notificationPreferencesRepo,
  });

  final RemindersRepo remindersRepo;
  final ReminderScheduler reminderScheduler;
  final NotificationPreferencesRepo notificationPreferencesRepo;

  /// With [signedIn] false every notification is cancelled, since reminders
  /// belong to the account that made them.
  Future<void> call({bool signedIn = true, DateTime? now}) async {
    final preferences = notificationPreferencesRepo.read();
    final allowed =
        signedIn && preferences.enabled && preferences.medicationReminders;
    if (!allowed) return reminderScheduler.scheduleAll(const []);
    final reminders = await remindersRepo.getReminders();
    final pause = await remindersRepo.getPause();
    final moment = now ?? DateTime.now();
    await reminderScheduler.scheduleAll(
      reminders.fold(
        (_) => const [],
        (all) => [
          for (final reminder in all)
            if (reminder.isScheduled) reminder,
        ],
      ),
      // A pause that is over is no pause.
      resumeOn: pause.fold(
        (_) => null,
        (pause) => pause.pausedOn(moment) ? pause.resumeOn : null,
      ),
    );
  }
}
