import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/authentication/domain/entities/app_user.dart';
import 'package:roshita/features/authentication/domain/entities/auth_failure.dart';
import 'package:roshita/features/authentication/domain/entities/google_registration.dart';
import 'package:roshita/features/authentication/domain/entities/professional_profile.dart';
import 'package:roshita/features/authentication/domain/repos/auth_repo.dart';
import 'package:roshita/features/authentication/domain/usecases/register_professional_use_case.dart';
import 'package:roshita/features/onboarding/domain/entities/user_role.dart';

/// Signing in, registering and linking with a Google account. Each step asks
/// Google for a new ID token, which the server reads once.
class GoogleAccountUseCase {
  const GoogleAccountUseCase({required this.authRepo});

  final AuthRepo authRepo;

  Future<Either<Failure, AppUser>> logIn({required bool rememberMe}) =>
      authRepo.loginWithGoogle(rememberMe: rememberMe);

  Future<Either<Failure, GoogleRegistration>> register({
    required UserRole role,
    required bool rememberMe,
  }) async {
    // Nobody can make an administrator.
    if (!role.canSignUp) return left(AuthFailure(AuthError.roleNotAllowed));
    return authRepo.registerWithGoogle(role: role, rememberMe: rememberMe);
  }

  /// The licence is the same as when registering with a password.
  Future<Either<Failure, GoogleRegistration>> complete({
    required UserRole role,
    required String licenceId,
  }) async {
    if (role != UserRole.pharmacist) {
      return left(AuthFailure(AuthError.roleNotAllowed));
    }
    final licence = licenceId.trim();
    if (licence.length < RegisterProfessionalUseCase.minLicenceLength) {
      return left(AuthFailure(AuthError.emptyLicence));
    }
    return authRepo.completeGoogleRegistration(
      role: role,
      application: LicenceApplication(
        licenceId: licence,
        licenceCardName: '',
      ),
    );
  }

  Future<Either<Failure, GoogleLinkResult>> link() => authRepo.linkGoogle();
}
