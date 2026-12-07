import 'dart:math' as math;

import 'package:roshita/core/errors/failure_messages.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/core/utils/theme/status_colors.dart';
import 'package:roshita/features/admin/domain/entities/admin_failure.dart';
import 'package:roshita/features/admin/domain/entities/licence_applicant.dart';
import 'package:roshita/features/admin/domain/entities/managed_user.dart';
import 'package:roshita/features/admin/domain/entities/erasure_request.dart';
import 'package:roshita/features/authentication/domain/entities/professional_profile.dart';
import 'package:roshita/features/onboarding/domain/entities/user_role.dart';
import 'package:roshita/l10n/app_localizations.dart';

export 'package:roshita/core/functions/initials_of.dart' show initialsOf;

/// A short remark shown as a colored chip.
typedef Flag = ({String label, StatusTone tone});

/// Such as "HS" for "Dr. Hany Saleh".
extension AdminLabels on AppLocalizations {
  String roleName(UserRole role) => switch (role) {
    UserRole.patient => rolePatient,
    UserRole.pharmacist => rolePharmacist,
    UserRole.admin => administrator,
  };

  /// A role by the server's name, such as `Doctor`. Unknown ones show as sent.
  String accountRoleName(String role) => switch (role) {
    'Patient' => rolePatient,
    'Pharmacist' => rolePharmacist,
    'Admin' => administrator,
    'Researcher' => roleResearcher,
    _ => role,
  };

  String accountStatusName(AccountStatus status) => switch (status) {
    AccountStatus.active => accountActive,
    AccountStatus.suspended => accountSuspended,
    AccountStatus.deactivated => accountDeactivated,
  };

  /// A prescription or suggestion status by the server's name.
  String recordStatusName(String status) => switch (status.toLowerCase()) {
    'active' => dashStatusActive,
    'cancelled' => dashStatusCancelled,
    'pending' => dashStatusPending,
    'approved' => dashStatusApproved,
    'rejected' => dashStatusRejected,
    _ => status,
  };

  String auditActionName(String action) => switch (action) {
    'UserActivated' => auditUserActivated,
    'UserDeactivated' => auditUserDeactivated,
    'UserSuspended' => auditUserSuspended,
    'UserRoleChanged' => auditUserRoleChanged,
    'UserUpdated' => auditUserUpdated,
    'UserDeleted' => auditUserDeleted,
    'NotificationBroadcastSent' => auditAnnouncementSent,
    'PharmacistApproved' => auditPharmacistApproved,
    'PharmacistRejected' => auditPharmacistRejected,
    // A newer kind reads as words rather than as one long name.
    _ => action.replaceAllMapped(RegExp(r'(?<=[a-z])(?=[A-Z])'), (_) => ' '),
  };

  String audienceName(String audience) => switch (audience) {
    'All' => audienceAll,
    'Patients' => dashPatients,
    'Pharmacists' => dashPharmacists,
    'Selected' => audienceSelected,
    _ => audience,
  };

  String erasureReasonName(ErasureReason? reason) => switch (reason) {
    ErasureReason.patientRequest => erasureByPatient,
    ErasureReason.guardianRequest => erasureByGuardian,
    ErasureReason.consentWithdrawn => erasureConsentWithdrawn,
    null => notStated,
  };

  /// The line under an applicant's name in the queue.
  String applicantQueueLine(LicenceApplicant applicant, DateTime now) => [
    if (applicantWorkplace(applicant).isNotEmpty) applicantWorkplace(applicant),
    '\u2066${applicant.application.licenceId}\u2069',
    timeAgo(applicant.profile.submittedAt, now),
  ].join(' · ');

  /// Where the applicant works, when the server keeps it.
  String applicantWorkplace(LicenceApplicant applicant) =>
      applicant.application.pharmacyName;

  /// Such as "2 h ago" or "Yesterday".
  String timeAgo(DateTime moment, DateTime now) {
    final passed = now.difference(moment);
    if (passed.inMinutes < 60) {
      return minutesAgo(math.max(passed.inMinutes, 1));
    }
    if (passed.inHours < 24) return hoursAgo(passed.inHours);
    return passed.inDays == 1 ? yesterday : daysAgo(passed.inDays);
  }

  /// Where an account stands.
  Flag statusFlag(LicenceApplicant applicant) {
    if (!applicant.isStatusKnown) {
      return (label: statusUnknown, tone: StatusTone.missing);
    }
    return switch (applicant.status) {
      LicenceStatus.approved => (label: verified, tone: StatusTone.safe),
      LicenceStatus.rejected => (
        label: statusRejected,
        tone: StatusTone.critical,
      ),
      LicenceStatus.needsNewPhoto => (
        label: flagWaitingForPhoto,
        tone: StatusTone.minor,
      ),
      LicenceStatus.underReview || LicenceStatus.emailPending => (
        label: statusPending,
        tone: StatusTone.moderate,
      ),
    };
  }

  String adminMessage(Failure failure) => switch (failure) {
    AdminFailure(:final error) => switch (error) {
      AdminError.notAdmin => errorNotAdmin,
      AdminError.unknownApplicant => errorUnknownApplicant,
      AdminError.notWaiting => errorApplicantNotWaiting,
      AdminError.noteRequired => errorApplicantNoteRequired,
      AdminError.noteTooLong => errorNotesTooLong,
      AdminError.checksNotConfirmed => errorChecksNotConfirmed,
      AdminError.unknownRequest => errorUnknownErasure,
      AdminError.alreadyErased => errorAlreadyErased,
      AdminError.noErasureReason => errorNoErasureReason,
      AdminError.erasureNotConfirmed => errorErasureNotConfirmed,
      AdminError.nameRequired => errorNameRequired,
      AdminError.invalidSuspensionEnd => errorInvalidSuspensionEnd,
      AdminError.deletionNotConfirmed => errorDeletionNotConfirmed,
      AdminError.announcementIncomplete => errorAnnouncementIncomplete,
      AdminError.noRecipients => errorNoRecipients,
      AdminError.tooManyRecipients => errorTooManyRecipients,
    },
    _ => describe(failure),
  };
}
