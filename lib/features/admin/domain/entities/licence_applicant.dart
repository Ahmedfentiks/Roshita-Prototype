import 'package:equatable/equatable.dart';
import 'package:roshita/features/authentication/domain/entities/licence_checks.dart';
import 'package:roshita/features/authentication/domain/entities/professional_profile.dart';
import 'package:roshita/features/onboarding/domain/entities/user_role.dart';

/// A pharmacist or doctor whose licence an administrator looks at.
class LicenceApplicant extends Equatable {
  const LicenceApplicant({
    required this.id,
    required this.fullName,
    required this.email,
    required this.role,
    required this.profile,
    required this.checks,
    this.bio = '',
    this.isStatusKnown = true,
  });

  /// False when the server names a status this app does not know. Nothing can
  /// then be decided, and no status is claimed.
  final bool isStatusKnown;
  final String bio;

  final String id;
  final String fullName;
  final String email;
  final UserRole role;
  final ProfessionalProfile profile;
  final LicenceChecks checks;

  LicenceStatus get status => profile.status;

  LicenceApplication get application => profile.application;

  /// Whether the administrator can decide now.
  bool get isWaiting => isStatusKnown && status == LicenceStatus.underReview;

  @override
  List<Object?> get props => [
    id,
    fullName,
    email,
    role,
    profile,
    checks,
    bio,
    isStatusKnown,
  ];
}

/// What an administrator can do with a waiting application.
enum LicenceDecision {
  approve,
  reject,
  askForPhoto;

  LicenceStatus get outcome => switch (this) {
    LicenceDecision.approve => LicenceStatus.approved,
    LicenceDecision.reject => LicenceStatus.rejected,
    LicenceDecision.askForPhoto => LicenceStatus.needsNewPhoto,
  };
}
