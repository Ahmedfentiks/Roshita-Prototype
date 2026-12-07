import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/authentication/domain/entities/auth_failure.dart';
import 'package:roshita/features/authentication/domain/entities/registration.dart';
import 'package:roshita/features/authentication/domain/repos/auth_repo.dart';
import 'package:roshita/features/authentication/domain/helpers/validate_account.dart';

class RegisterUseCase {
  const RegisterUseCase({required this.authRepo});

  final AuthRepo authRepo;

  Future<Either<Failure, Registration>> call({
    required String fullName,
    required String email,
    required String password,
    required bool acceptedTerms,
  }) async {
    final error = validateAccount(fullName, email, password, acceptedTerms);
    if (error != null) return left(AuthFailure(error));

    return authRepo.register(
      fullName: fullName.trim(),
      email: email.trim(),
      password: password,
    );
  }
}
