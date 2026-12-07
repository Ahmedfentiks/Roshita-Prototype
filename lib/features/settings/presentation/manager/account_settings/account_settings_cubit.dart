import 'package:roshita/core/manager/submission/submission_cubit.dart';
import 'package:roshita/features/authentication/domain/entities/registration.dart';
import 'package:roshita/features/authentication/domain/usecases/update_account_use_case.dart';

class AccountSettingsCubit extends SubmissionCubit {
  AccountSettingsCubit({required this.updateAccountUseCase});

  final UpdateAccountUseCase updateAccountUseCase;

  /// What the last successful save did.
  AccountUpdate? update;

  Future<void> save({
    required String fullName,
    required String email,
    required String newPassword,
    required String currentPassword,
  }) => run(
    () => updateAccountUseCase(
      fullName: fullName,
      email: email,
      newPassword: newPassword,
      currentPassword: currentPassword,
    ),
    onSuccess: (value) => update = value,
  );
}
