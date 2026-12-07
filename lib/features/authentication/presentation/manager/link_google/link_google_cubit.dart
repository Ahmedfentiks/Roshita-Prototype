import 'package:roshita/core/manager/submission/submission_cubit.dart';
import 'package:roshita/features/authentication/domain/entities/google_registration.dart';
import 'package:roshita/features/authentication/domain/usecases/google_account_use_case.dart';

/// Links a Google account to the signed in account.
class LinkGoogleCubit extends SubmissionCubit {
  LinkGoogleCubit({required this.googleAccountUseCase});

  final GoogleAccountUseCase googleAccountUseCase;

  GoogleLinkResult? result;

  Future<void> link() =>
      run(googleAccountUseCase.link, onSuccess: (value) => result = value);
}
