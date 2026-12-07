import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/medication_reminders/domain/entities/reminder.dart';
import 'package:roshita/features/medication_reminders/domain/repos/reminders_repo/reminders_repo.dart';

/// The doses of a day in time order, with those already answered. Nothing is
/// due while the reminders are paused.
class GetDosesUseCase {
  const GetDosesUseCase({required this.remindersRepo});

  final RemindersRepo remindersRepo;

  Future<Either<Failure, List<ScheduledDose>>> call(DateTime day) async {
    final record = await remindersRepo.getDay(day);
    return record.map(
      (record) => [
        for (final reminder in record.reminders)
          if (reminder.enabled)
            for (final at in record.timesOn(reminder, day))
              record.dose(reminder, at),
      ]..sort((a, b) => a.at.compareTo(b.at)),
    );
  }
}
