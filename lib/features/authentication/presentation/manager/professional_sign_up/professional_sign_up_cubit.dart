import 'package:roshita/core/manager/submission/submission_cubit.dart';
import 'package:roshita/features/authentication/domain/entities/professional_profile.dart';
import 'package:roshita/features/authentication/domain/entities/registration.dart';
import 'package:roshita/features/authentication/domain/usecases/register_professional_use_case.dart';
import 'package:roshita/features/onboarding/domain/entities/user_role.dart';

/// Creates a pharmacist or doctor account.
class ProfessionalSignUpCubit extends SubmissionCubit {
  ProfessionalSignUpCubit({required this.registerProfessionalUseCase});

  final RegisterProfessionalUseCase registerProfessionalUseCase;

  Registration? registration;

  Future<void> register({
    required UserRole role,
    required String fullName,
    required String email,
    required String password,
    required LicenceApplication application,
    required bool acceptedTerms,
  }) => run(
    () => registerProfessionalUseCase(
      role: role,
      fullName: fullName,
      email: email,
      password: password,
      application: application,
      acceptedTerms: acceptedTerms,
    ),
    onSuccess: (value) => registration = value,
  );
}
