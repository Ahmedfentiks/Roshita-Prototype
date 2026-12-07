import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/medication_reminders/domain/entities/reminder.dart';
import 'package:roshita/features/medication_reminders/domain/repos/reminder_scheduler/reminder_scheduler.dart';
import 'package:roshita/features/medication_reminders/domain/repos/reminders_repo/reminders_repo.dart';
import 'package:roshita/features/medication_reminders/domain/entities/reminder_failure.dart';
import 'package:roshita/features/medication_reminders/domain/usecases/sync_reminders_use_case.dart';

/// Saves a reminder and schedules it. Gives back what the device allows, so the
/// screen can say when notifications are off.
class SaveReminderUseCase {
  const SaveReminderUseCase({
    required this.remindersRepo,
    required this.reminderScheduler,
    required this.syncRemindersUseCase,
  });

  final RemindersRepo remindersRepo;
  final ReminderScheduler reminderScheduler;
  final SyncRemindersUseCase syncRemindersUseCase;

  Future<Either<Failure, ReminderPermission>> call(
    Reminder reminder, {
    DateTime? now,
  }) async {
    final medication = reminder.medication.trim();
    if (medication.isEmpty) {
      return left(ReminderFailure(ReminderError.emptyMedication));
    }
    final times = reminder.times.toSet().toList()..sort();
    if (times.length > Reminder.maxTimesPerDay) {
      return left(ReminderFailure(ReminderError.tooManyTimes));
    }
    final period = reminder.period;
    if (period != null) {
      if (period.end.isBefore(period.start)) {
        return left(ReminderFailure(ReminderError.invalidPeriod));
      }
      if (period.days > ReminderPeriod.maxDays) {
        return left(ReminderFailure(ReminderError.periodTooLong));
      }
      // One already over would never ring: only a new or changed one is
      // refused, never one that has run its course.
      if (reminder.enabled && reminder.hasEndedBy(now ?? DateTime.now())) {
        return left(ReminderFailure(ReminderError.periodEnded));
      }
    }
    final result = await remindersRepo.save(
      reminder.copyWith(
        medication: medication,
        dose: reminder.dose.trim(),
        times: times,
      ),
    );
    return result.fold(left, _schedule);
  }

  Future<Either<Failure, ReminderPermission>> _schedule(Reminder saved) async {
    // The system asks only once; later calls answer straight away.
    final permission = saved.isScheduled
        ? await reminderScheduler.requestPermission(alarms: saved.ringsAsAlarm)
        : ReminderPermission.granted;
    await syncRemindersUseCase();
    return right(permission);
  }
}
