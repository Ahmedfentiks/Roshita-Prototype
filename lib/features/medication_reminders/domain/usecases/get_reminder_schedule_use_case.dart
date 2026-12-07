import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/core/functions/day_of.dart';
import 'package:roshita/features/medication_reminders/domain/entities/next_doses.dart';
import 'package:roshita/features/medication_reminders/domain/repos/reminders_repo/reminders_repo.dart';

/// Every time one medicine is due over the next days, with those already
/// answered today. Days of a pause have no times.
class GetReminderScheduleUseCase {
  const GetReminderScheduleUseCase({required this.remindersRepo});

  final RemindersRepo remindersRepo;

  Future<Either<Failure, ReminderSchedule>> call(
    String id, {
    DateTime? now,
  }) async {
    final moment = now ?? DateTime.now();
    final record = await remindersRepo.getDay(moment);
    return record.flatMap((record) {
      final found = record.reminders.where((reminder) => reminder.id == id);
      if (found.isEmpty) return left(UnexpectedFailure('No reminder $id'));
      final reminder = found.first;
      final today = dayOf(moment);
      final days = <ScheduleDay>[];
      for (var offset = 0; offset < ReminderSchedule.shownDays; offset++) {
        final day = DateTime(today.year, today.month, today.day + offset);
        final doses = [
          for (final at in record.timesOn(reminder, day))
            record.dose(reminder, at),
        ];
        if (doses.isNotEmpty) days.add(ScheduleDay(day: day, doses: doses));
      }
      final next = DateTime(
        today.year,
        today.month,
        today.day + ReminderSchedule.shownDays,
      );
      return right(
        ReminderSchedule(
          reminder: reminder,
          days: days,
          // Times, and a day on which to have them, are still to come.
          hasMore:
              reminder.times.isNotEmpty &&
              (reminder.isActiveOn(next) ||
                  (reminder.period?.end.isAfter(next) ?? false)),
          resumesOn: record.pause.pausedOn(moment)
              ? record.pause.resumeOn
              : null,
        ),
      );
    });
  }
}
