import 'package:roshita/core/manager/submission/submission_cubit.dart';
import 'package:roshita/features/authentication/domain/usecases/request_password_reset_use_case.dart';

class ForgotPasswordCubit extends SubmissionCubit {
  ForgotPasswordCubit({required this.requestPasswordResetUseCase});

  final RequestPasswordResetUseCase requestPasswordResetUseCase;

  Future<void> sendLink(String email) =>
      run(() => requestPasswordResetUseCase(email));
}
