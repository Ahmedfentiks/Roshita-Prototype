import 'package:roshita/core/manager/submission/submission_cubit.dart';
import 'package:roshita/features/authentication/domain/entities/registration.dart';
import 'package:roshita/features/authentication/domain/usecases/register_use_case.dart';

class SignUpCubit extends SubmissionCubit {
  SignUpCubit({required this.registerUseCase});

  final RegisterUseCase registerUseCase;

  /// The account the last successful submission created.
  Registration? registration;

  Future<void> register({
    required String fullName,
    required String email,
    required String password,
    required bool acceptedTerms,
  }) => run(
    () => registerUseCase(
      fullName: fullName,
      email: email,
      password: password,
      acceptedTerms: acceptedTerms,
    ),
    onSuccess: (value) => registration = value,
  );
}
