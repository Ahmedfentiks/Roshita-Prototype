import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/medication_reminders/domain/entities/reminder.dart';
import 'package:roshita/features/medication_reminders/domain/repos/reminders_repo/reminders_repo.dart';

/// One of the saved reminders.
class GetReminderUseCase {
  const GetReminderUseCase({required this.remindersRepo});

  final RemindersRepo remindersRepo;

  Future<Either<Failure, Reminder>> call(String id) async {
    final all = await remindersRepo.getReminders();
    return all.flatMap((reminders) {
      for (final reminder in reminders) {
        if (reminder.id == id) return right(reminder);
      }
      return left(UnexpectedFailure('No reminder $id'));
    });
  }
}
