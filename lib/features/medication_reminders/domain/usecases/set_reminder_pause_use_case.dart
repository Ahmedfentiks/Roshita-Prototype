import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/core/functions/day_of.dart';
import 'package:roshita/features/medication_reminders/domain/entities/reminder_failure.dart';
import 'package:roshita/features/medication_reminders/domain/entities/reminder_pause.dart';
import 'package:roshita/features/medication_reminders/domain/repos/reminders_repo/reminders_repo.dart';
import 'package:roshita/features/medication_reminders/domain/usecases/sync_reminders_use_case.dart';

/// Pauses every reminder until a day, or ends the pause, and schedules the
/// reminders again so that they ring from that day.
class SetReminderPauseUseCase {
  const SetReminderPauseUseCase({
    required this.remindersRepo,
    required this.syncRemindersUseCase,
  });

  final RemindersRepo remindersRepo;
  final SyncRemindersUseCase syncRemindersUseCase;

  /// [resumeOn] is the first day they ring again: after today, and within
  /// [ReminderPause.maxDays]. Without it the pause ends.
  Future<Either<Failure, Unit>> call(
    DateTime? resumeOn, {
    DateTime? now,
  }) async {
    final today = dayOf(now ?? DateTime.now());
    final day = resumeOn == null ? null : dayOf(resumeOn);
    if (day != null &&
        (!day.isAfter(today) ||
            daysBetween(today, day) > ReminderPause.maxDays)) {
      return left(ReminderFailure(ReminderError.invalidPause));
    }
    final saved = await remindersRepo.setPause(ReminderPause(resumeOn: day));
    if (saved.isRight()) await syncRemindersUseCase(now: now);
    return saved;
  }
}
