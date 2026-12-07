import 'package:roshita/core/errors/failure_messages.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/core/manager/submission/submission_cubit.dart';
import 'package:roshita/features/authentication/domain/entities/auth_failure.dart';
import 'package:roshita/l10n/app_localizations.dart';

extension AuthErrorMessage on AppLocalizations {
  String failureMessage(Failure failure) {
    if (failure is! AuthFailure) return describe(failure);
    return switch (failure.error) {
      AuthError.emptyName => errorEmptyName,
      AuthError.invalidEmail => errorInvalidEmail,
      AuthError.emptyPassword => errorEmptyPassword,
      AuthError.weakPassword => errorWeakPassword,
      AuthError.passwordMismatch => errorPasswordMismatch,
      AuthError.termsNotAccepted => errorTermsNotAccepted,
      AuthError.incorrectPassword => errorIncorrectPassword,
      AuthError.accountNotFound => errorAccountNotFound,
      AuthError.emailAlreadyRegistered => errorEmailRegistered,
      AuthError.licenceAlreadyRegistered => errorLicenceRegistered,
      AuthError.emptyLicence => errorEmptyLicence,
      AuthError.roleNotAllowed => errorRoleNotAllowed,
      AuthError.unsupportedAccount => errorUnsupportedAccount,
      AuthError.emailNotVerified => errorEmailNotVerified,
      // The server explains a pending or rejected licence itself.
      AuthError.awaitingApproval =>
        failure.serverMessage ?? errorAwaitingApproval,
      AuthError.registrationRejected =>
        failure.serverMessage ?? errorRegistrationRejected,
      AuthError.emptyCurrentPassword => errorEmptyCurrentPassword,
      AuthError.sameEmail => errorSameEmail,
      AuthError.registrationIncomplete => errorRegistrationIncomplete,
      AuthError.accountLocked => errorAccountLocked,
      // Closing the picker is a choice, not an error.
      AuthError.googleCancelled => '',
      AuthError.googleRegistrationRequired => errorGoogleRegistrationRequired,
      AuthError.accountLinkingRequired => errorAccountLinkingRequired,
      AuthError.googleEmailNotVerified => errorGoogleEmailNotVerified,
      AuthError.googleTokenInvalid => errorGoogleTokenInvalid,
      AuthError.googleNotConfigured => errorGoogleNotConfigured,
      AuthError.googleUnavailable => errorGoogleUnavailable,
      AuthError.googleAlreadyRegistered => errorGoogleAlreadyRegistered,
      AuthError.googleLinkedElsewhere => errorGoogleLinkedElsewhere,
      AuthError.accountHasOtherGoogle => errorAccountHasOtherGoogle,
      AuthError.registrationAlreadyCompleted =>
        errorRegistrationAlreadyCompleted,
      AuthError.reauthenticationFailed => errorReauthenticationFailed,
      AuthError.accountCannotBeDeleted => errorAccountCannotBeDeleted,
      AuthError.deletionConflict => errorDeletionConflict,
    };
  }
}

extension SubmissionStateX on SubmissionState {
  /// The auth error of a failed submission, if that is what this state is.
  AuthError? get authError => switch (this) {
    SubmissionFailure(failure: AuthFailure(:final error)) => error,
    _ => null,
  };
}
