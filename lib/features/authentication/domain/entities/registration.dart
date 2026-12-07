import 'package:equatable/equatable.dart';

/// A new account. It cannot be used until its email address is verified, and a
/// pharmacist or doctor also waits for an administrator.
class Registration extends Equatable {
  const Registration({
    required this.email,
    required this.verificationEmailSent,
    this.needsApproval = false,
  });

  final String email;

  /// False when the account was created but the email could not be sent, so
  /// the user should ask for a new one.
  final bool verificationEmailSent;
  final bool needsApproval;

  @override
  List<Object?> get props => [email, verificationEmailSent, needsApproval];
}

/// What a change to the account did.
class AccountUpdate extends Equatable {
  const AccountUpdate({
    this.emailChangePending = false,
    this.passwordChanged = false,
  });

  /// A link was sent to the new address. The email changes when it is opened.
  final bool emailChangePending;

  /// The password changed, which ended every session, this one included.
  final bool passwordChanged;

  @override
  List<Object?> get props => [emailChangePending, passwordChanged];
}
