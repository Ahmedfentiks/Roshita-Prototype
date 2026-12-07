import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/core/utils/validators.dart';
import 'package:roshita/features/authentication/domain/entities/auth_failure.dart';
import 'package:roshita/features/authentication/domain/entities/registration.dart';
import 'package:roshita/features/authentication/domain/repos/auth_repo.dart';

/// Saves the account settings. A new email or password needs the current
/// password. A new email only takes effect once the link sent to it is opened,
/// and a new password ends the session.
class UpdateAccountUseCase {
  const UpdateAccountUseCase({required this.authRepo});

  final AuthRepo authRepo;

  Future<Either<Failure, AccountUpdate>> call({
    required String fullName,
    required String email,
    String newPassword = '',
    String currentPassword = '',
  }) async {
    final user = authRepo.currentUser;
    if (user == null) return left(AuthFailure(AuthError.accountNotFound));
    if (fullName.trim().isEmpty) return left(AuthFailure(AuthError.emptyName));
    if (!Validators.isValidEmail(email)) {
      return left(AuthFailure(AuthError.invalidEmail));
    }
    final emailChanged =
        email.trim().toLowerCase() != user.email.trim().toLowerCase();
    final passwordChanged = newPassword.isNotEmpty;
    if (passwordChanged && !Validators.isStrongPassword(newPassword)) {
      return left(AuthFailure(AuthError.weakPassword));
    }
    if ((emailChanged || passwordChanged) && currentPassword.isEmpty) {
      return left(AuthFailure(AuthError.emptyCurrentPassword));
    }

    if (fullName.trim() != user.fullName) {
      final renamed = await authRepo.updateName(fullName.trim());
      if (renamed case Left(:final value)) return left(value);
    }
    if (emailChanged) {
      final changed = await authRepo.changeEmail(
        newEmail: email.trim(),
        currentPassword: currentPassword,
      );
      if (changed case Left(:final value)) return left(value);
    }
    // Last, since it ends the session.
    if (passwordChanged) {
      final changed = await authRepo.changePassword(
        currentPassword: currentPassword,
        newPassword: newPassword,
      );
      if (changed case Left(:final value)) return left(value);
    }
    return right(
      AccountUpdate(
        emailChangePending: emailChanged,
        passwordChanged: passwordChanged,
      ),
    );
  }
}
