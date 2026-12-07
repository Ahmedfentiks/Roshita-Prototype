import 'package:roshita/core/errors/failures.dart';

enum AuthError {
  emptyName,
  invalidEmail,
  emptyPassword,
  weakPassword,
  passwordMismatch,
  termsNotAccepted,
  incorrectPassword,
  accountNotFound,
  emailAlreadyRegistered,
  licenceAlreadyRegistered,
  emptyLicence,
  roleNotAllowed,

  /// A kind of account this version of the app has no screens for.
  unsupportedAccount,

  /// The email address has not been confirmed with the link sent to it.
  emailNotVerified,

  /// An administrator has not approved the licence yet.
  awaitingApproval,

  /// An administrator rejected the licence.
  registrationRejected,

  /// Changing the email or password needs the current password.
  emptyCurrentPassword,
  sameEmail,

  /// A pharmacist or doctor registered but has not given the professional
  /// details yet.
  registrationIncomplete,

  /// The account is locked for now.
  accountLocked,

  /// The person closed the Google account picker. Nothing to tell them.
  googleCancelled,

  /// No account uses this Google account, or its email: it can register.
  googleRegistrationRequired,

  /// An account with the Google account's email exists, but is not linked.
  /// The person signs in with the password and links it in the settings.
  accountLinkingRequired,

  /// Google says the address of the account is not verified.
  googleEmailNotVerified,

  /// Google's token was refused: it expired, or is for another app.
  googleTokenInvalid,

  /// The server has no Google client set up, or this build has none.
  googleNotConfigured,

  /// The server could not reach Google to check the token.
  googleUnavailable,

  /// This Google account has an account already: it should sign in.
  googleAlreadyRegistered,

  /// This Google account is linked to another account, and never moves.
  googleLinkedElsewhere,

  /// This account is linked to another Google account.
  accountHasOtherGoogle,

  /// A pharmacist or doctor registration is already complete.
  registrationAlreadyCompleted,

  /// Deleting the account: the password or Google account did not prove it.
  reauthenticationFailed,

  /// Administrators cannot delete their account.
  accountCannotBeDeleted,

  /// Data changed during the deletion, so nothing was deleted: try again.
  deletionConflict,
}

class AuthFailure extends Failure {
  AuthFailure(this.error, {this.serverMessage}) : super(error.name);

  final AuthError error;

  /// The server's own words, when it gave a reason.
  final String? serverMessage;
}
