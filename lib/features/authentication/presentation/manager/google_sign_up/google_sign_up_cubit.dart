import 'package:roshita/core/manager/submission/submission_cubit.dart';
import 'package:roshita/features/authentication/domain/entities/google_registration.dart';
import 'package:roshita/features/authentication/domain/entities/professional_profile.dart';
import 'package:roshita/features/authentication/domain/usecases/google_account_use_case.dart';
import 'package:roshita/features/onboarding/domain/entities/user_role.dart';

/// Makes an account from a Google account, in the two steps a pharmacist or a
/// doctor needs.
class GoogleSignUpCubit extends SubmissionCubit {
  GoogleSignUpCubit({required this.googleAccountUseCase});

  final GoogleAccountUseCase googleAccountUseCase;

  /// What the last step gave, once it succeeded.
  GoogleRegistration? registration;

  Future<void> register(UserRole role) => run(
    () => googleAccountUseCase.register(role: role, rememberMe: true),
    onSuccess: (value) => registration = value,
  );

  Future<void> complete({
    required UserRole role,
    required String licenceId,
  }) => run(
    () => googleAccountUseCase.complete(
      role: role,
      licenceId: licenceId,
    ),
    onSuccess: (value) => registration = value,
  );
}
