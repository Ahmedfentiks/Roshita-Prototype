import 'package:equatable/equatable.dart';

/// Where a professional account is in the licence check. Only the service may
/// move it forward.
enum LicenceStatus {
  emailPending,
  underReview,
  approved,

  /// The administrator asked for a clearer photo of the card.
  needsNewPhoto,
  rejected,
}

/// The licence details a pharmacist submits.
class LicenceApplication extends Equatable {
  const LicenceApplication({
    required this.licenceId,
    required this.licenceCardName,
    this.pharmacyName = '',
  });

  final String licenceId;

  /// Where a pharmacist works.
  final String pharmacyName;

  /// File name of the uploaded licence card.
  final String licenceCardName;

  @override
  List<Object?> get props => [
    licenceId,
    pharmacyName,
    licenceCardName,
  ];
}

class ProfessionalProfile extends Equatable {
  const ProfessionalProfile({
    required this.application,
    required this.status,
    required this.submittedAt,
    this.emailVerifiedAt,
    this.reviewNote = '',
    this.reviewedAt,
  });

  final LicenceApplication application;
  final LicenceStatus status;
  final DateTime submittedAt;
  final DateTime? emailVerifiedAt;

  /// What the administrator wrote to the applicant with the last decision.
  final String reviewNote;
  final DateTime? reviewedAt;

  ProfessionalProfile copyWith({
    LicenceStatus? status,
    DateTime? emailVerifiedAt,
    String? reviewNote,
    DateTime? reviewedAt,
  }) => ProfessionalProfile(
    application: application,
    status: status ?? this.status,
    submittedAt: submittedAt,
    emailVerifiedAt: emailVerifiedAt ?? this.emailVerifiedAt,
    reviewNote: reviewNote ?? this.reviewNote,
    reviewedAt: reviewedAt ?? this.reviewedAt,
  );

  @override
  List<Object?> get props => [
    application,
    status,
    submittedAt,
    emailVerifiedAt,
    reviewNote,
    reviewedAt,
  ];
}
