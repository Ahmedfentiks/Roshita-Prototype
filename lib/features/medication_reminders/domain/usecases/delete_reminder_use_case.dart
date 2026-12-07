import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/medication_reminders/domain/repos/reminders_repo/reminders_repo.dart';
import 'package:roshita/features/medication_reminders/domain/usecases/sync_reminders_use_case.dart';

class DeleteReminderUseCase {
  const DeleteReminderUseCase({
    required this.remindersRepo,
    required this.syncRemindersUseCase,
  });

  final RemindersRepo remindersRepo;
  final SyncRemindersUseCase syncRemindersUseCase;

  Future<Either<Failure, Unit>> call(String id) async {
    final result = await remindersRepo.delete(id);
    await syncRemindersUseCase();
    return result;
  }
}
