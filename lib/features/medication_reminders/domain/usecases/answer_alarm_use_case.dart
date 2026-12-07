import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/medication_reminders/domain/entities/alarm_event.dart';
import 'package:roshita/features/medication_reminders/domain/entities/reminder.dart';
import 'package:roshita/features/medication_reminders/domain/repos/reminder_scheduler/reminder_scheduler.dart';
import 'package:roshita/features/medication_reminders/domain/repos/reminders_repo/reminders_repo.dart';

/// Answers a ringing reminder: the dose was taken or skipped, it rings again
/// later, or it is silenced. Each answer stops the ringing.
class AnswerAlarmUseCase {
  const AnswerAlarmUseCase({
    required this.remindersRepo,
    required this.reminderScheduler,
  });

  /// The snooze of the notification's button, and the one chosen first.
  static const snoozeFor = Duration(minutes: 10);

  /// The minutes a patient can choose to snooze for.
  static const snoozeChoices = [5, 10, 15, 30];

  final RemindersRepo remindersRepo;
  final ReminderScheduler reminderScheduler;

  /// The reminder that rang, if it still exists.
  Future<Either<Failure, Reminder?>> reminderOf(AlarmEvent event) async {
    final all = await remindersRepo.getReminders();
    return all.map((reminders) {
      for (final reminder in reminders) {
        if (reminder.id == event.reminderId) return reminder;
      }
      return null;
    });
  }

  /// The dose is taken, at the time of the alarm or ahead of it, as when it is
  /// marked from the home screen. The answer is kept first, so that the
  /// scheduler sees the dose as answered and does not ring it today.
  Future<Either<Failure, Unit>> taken(AlarmEvent event, {DateTime? now}) async {
    final today = now ?? DateTime.now();
    final minutes = event.minutes ?? today.hour * 60 + today.minute;
    final recorded = await remindersRepo.markTaken(
      event.reminderId,
      DateTime(today.year, today.month, today.day, 0, minutes),
      at: today,
    );
    await reminderScheduler.stop(event.reminderId, event.minutes);
    return recorded;
  }

  /// The dose is left out on purpose: it stops asking, and is not counted as
  /// taken.
  Future<Either<Failure, Unit>> skip(AlarmEvent event, {DateTime? now}) async {
    final today = now ?? DateTime.now();
    final minutes = event.minutes ?? today.hour * 60 + today.minute;
    final recorded = await remindersRepo.markSkipped(
      event.reminderId,
      DateTime(today.year, today.month, today.day, 0, minutes),
    );
    await reminderScheduler.stop(event.reminderId, event.minutes);
    return recorded;
  }

  /// Rings again after [by], or after [snoozeFor] without it.
  Future<Either<Failure, Unit>> snooze(
    AlarmEvent event, {
    DateTime? now,
    Duration? by,
  }) async {
    await reminderScheduler.stop(event.reminderId, event.minutes);
    final found = await reminderOf(event);
    return found.fold(left, (reminder) async {
      if (reminder == null) return right(unit);
      final at = (now ?? DateTime.now()).add(by ?? snoozeFor);
      await reminderScheduler.snooze(
        reminder,
        event.minutes ?? at.hour * 60 + at.minute,
        at,
      );
      return right(unit);
    });
  }

  Future<void> dismiss(AlarmEvent event) =>
      reminderScheduler.stop(event.reminderId, event.minutes);
}
