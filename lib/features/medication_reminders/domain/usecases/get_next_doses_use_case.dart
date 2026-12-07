import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/core/functions/day_of.dart';
import 'package:roshita/features/medication_reminders/domain/entities/next_doses.dart';
import 'package:roshita/features/medication_reminders/domain/entities/reminder.dart';
import 'package:roshita/features/medication_reminders/domain/repos/reminders_repo/reminders_repo.dart';

/// What to take next once a dose is answered: when the same medicine is due
/// again, and when each of the others is.
class GetNextDosesUseCase {
  const GetNextDosesUseCase({required this.remindersRepo});

  /// How far ahead a medicine's next dose is looked for. A medicine with none
  /// by then, or none at all, has no next dose.
  static const lookAheadDays = 60;

  final RemindersRepo remindersRepo;

  Future<Either<Failure, NextDoses>> call(
    String reminderId, {
    DateTime? now,
  }) async {
    final moment = now ?? DateTime.now();
    final record = await remindersRepo.getDay(moment);
    return record.map((record) {
      final today = dayOf(moment);

      /// The first dose still to take that [wanted] accepts. Only today's
      /// answers are known: later doses cannot have been answered yet.
      ScheduledDose? firstDose(
        Reminder reminder,
        bool Function(DateTime at) wanted,
      ) {
        for (var offset = 0; offset < lookAheadDays; offset++) {
          final day = DateTime(today.year, today.month, today.day + offset);
          for (final at in record.timesOn(reminder, day)) {
            final dose = record.dose(reminder, at);
            if (dose.isPending && wanted(at)) return dose;
          }
        }
        return null;
      }

      Reminder? thisOne;
      final others = <ScheduledDose>[];
      for (final reminder in record.reminders) {
        if (!reminder.isScheduled) continue;
        if (reminder.id == reminderId) {
          thisOne = reminder;
        } else if (firstDose(reminder, (_) => true) case final dose?) {
          others.add(dose);
        }
      }
      others.sort((a, b) => a.at.compareTo(b.at));
      return NextDoses(
        ofThis: thisOne == null
            ? null
            : firstDose(thisOne, (at) => at.isAfter(moment)),
        others: others,
      );
    });
  }
}
