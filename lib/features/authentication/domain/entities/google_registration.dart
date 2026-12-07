import 'package:equatable/equatable.dart';
import 'package:roshita/features/authentication/domain/entities/app_user.dart';

/// Where a registration made with a Google account stands.
enum GoogleRegistrationStatus {
  /// A patient whose address Google vouches for: signed in at once.
  registered,

  /// The address must still be confirmed with the link the server sent.
  emailVerificationRequired,

  /// A pharmacist or doctor who has not given their professional details yet.
  registrationIncomplete,

  /// The professional details are in, and an administrator checks them.
  pendingApproval,
}

class GoogleRegistration extends Equatable {
  const GoogleRegistration({
    required this.status,
    required this.email,
    this.verificationEmailSent = false,
    this.message = '',
    this.user,
  });

  final GoogleRegistrationStatus status;

  /// The address of the Google account.
  final String email;

  /// False with [GoogleRegistrationStatus.emailVerificationRequired] when the
  /// link could not be sent, so the person should ask for a new one.
  final bool verificationEmailSent;

  /// The server's words, in English.
  final String message;

  /// Who is signed in, when [status] is registered.
  final AppUser? user;

  @override
  List<Object?> get props => [
    status,
    email,
    verificationEmailSent,
    message,
    user,
  ];
}

/// What linking a Google account did.
enum GoogleLinkResult { linked, alreadyLinked }
