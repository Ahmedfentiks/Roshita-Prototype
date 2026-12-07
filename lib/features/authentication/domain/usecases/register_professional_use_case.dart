import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/authentication/domain/entities/auth_failure.dart';
import 'package:roshita/features/authentication/domain/entities/professional_profile.dart';
import 'package:roshita/features/authentication/domain/entities/registration.dart';
import 'package:roshita/features/authentication/domain/repos/auth_repo.dart';
import 'package:roshita/features/authentication/domain/helpers/validate_account.dart';
import 'package:roshita/features/onboarding/domain/entities/user_role.dart';

class RegisterProfessionalUseCase {
  const RegisterProfessionalUseCase({required this.authRepo});

  /// The server takes licence numbers of 3 to 100 characters.
  static const minLicenceLength = 3;

  final AuthRepo authRepo;

  Future<Either<Failure, Registration>> call({
    required UserRole role,
    required String fullName,
    required String email,
    required String password,
    required LicenceApplication application,
    required bool acceptedTerms,
  }) async {
    // The one profession someone can apply for.
    if (role != UserRole.pharmacist) {
      return left(AuthFailure(AuthError.roleNotAllowed));
    }
    final licence = application.licenceId.trim();
    final error = fullName.trim().length < 2
        ? AuthError.emptyName
        : licence.length < minLicenceLength
        ? AuthError.emptyLicence
        : validateAccount(fullName, email, password, acceptedTerms);
    if (error != null) return left(AuthFailure(error));

    return authRepo.registerProfessional(
      role: role,
      fullName: fullName.trim(),
      email: email.trim(),
      password: password,
      application: LicenceApplication(
        licenceId: licence,
        licenceCardName: application.licenceCardName,
      ),
    );
  }
}
