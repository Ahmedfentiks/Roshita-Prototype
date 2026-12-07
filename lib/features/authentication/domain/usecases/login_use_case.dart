import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/core/utils/validators.dart';
import 'package:roshita/features/authentication/domain/entities/app_user.dart';
import 'package:roshita/features/authentication/domain/entities/auth_failure.dart';
import 'package:roshita/features/authentication/domain/repos/auth_repo.dart';

class LoginUseCase {
  const LoginUseCase({required this.authRepo});

  final AuthRepo authRepo;

  Future<Either<Failure, AppUser>> call({
    required String email,
    required String password,
    required bool rememberMe,
  }) async {
    if (!Validators.isValidEmail(email)) {
      return left(AuthFailure(AuthError.invalidEmail));
    }
    if (password.isEmpty) return left(AuthFailure(AuthError.emptyPassword));

    return authRepo.login(
      email: email.trim(),
      password: password,
      rememberMe: rememberMe,
    );
  }
}
