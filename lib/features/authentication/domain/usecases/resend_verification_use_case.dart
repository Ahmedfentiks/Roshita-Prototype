import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/core/utils/validators.dart';
import 'package:roshita/features/authentication/domain/entities/auth_failure.dart';
import 'package:roshita/features/authentication/domain/repos/auth_repo.dart';

/// Sends a new link for verifying the email address.
class ResendVerificationUseCase {
  const ResendVerificationUseCase({required this.authRepo});

  final AuthRepo authRepo;

  Future<Either<Failure, Unit>> call(String email) async {
    if (!Validators.isValidEmail(email)) {
      return left(AuthFailure(AuthError.invalidEmail));
    }
    return authRepo.resendVerificationEmail(email.trim());
  }
}
