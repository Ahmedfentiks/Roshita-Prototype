import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/authentication/domain/repos/auth_repo.dart';
import 'package:roshita/features/medication_reminders/domain/repos/reminders_repo/reminders_repo.dart';

/// Deletes the account on the server, which asks for the password (or a fresh
/// Google sign in for an account without one), then removes what the app keeps
/// on the device for it, its reminders. The server signs the person out.
class DeleteAccountUseCase {
  const DeleteAccountUseCase({
    required this.authRepo,
    required this.remindersRepo,
  });

  final AuthRepo authRepo;
  final RemindersRepo remindersRepo;

  Future<Either<Failure, Unit>> call({
    String? currentPassword,
    bool useGoogle = false,
  }) async {
    return authRepo.deleteAccount(
      currentPassword: currentPassword,
      useGoogle: useGoogle,
      // Reminders belong to the signed in account, so they go before it does.
      onDeleted: () async {
        final reminders = await remindersRepo.getReminders();
        for (final reminder in reminders.getOrElse(() => const [])) {
          await remindersRepo.delete(reminder.id);
        }
      },
    );
  }
}
