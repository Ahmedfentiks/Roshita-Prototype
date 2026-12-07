import 'package:roshita/core/errors/failures.dart';

/// Why an administrator's step was refused.
enum AdminError {
  notAdmin,
  unknownApplicant,

  /// Already decided, or waiting for the applicant.
  notWaiting,
  noteRequired,
  noteTooLong,
  checksNotConfirmed,
  unknownRequest,
  alreadyErased,
  noErasureReason,
  erasureNotConfirmed,
  nameRequired,

  /// A suspension must end in the future, within a year.
  invalidSuspensionEnd,

  /// Deleting an account needs the word DELETE typed.
  deletionNotConfirmed,

  /// An announcement needs a title and a message.
  announcementIncomplete,

  /// "Selected users" with nobody ticked, or with more than the server takes.
  noRecipients,
  tooManyRecipients,
}

class AdminFailure extends Failure {
  AdminFailure(this.error) : super(error.name);

  final AdminError error;
}
