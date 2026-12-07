import 'package:roshita/features/authentication/domain/entities/app_user.dart';
import 'package:roshita/features/authentication/domain/entities/professional_profile.dart';
import 'package:roshita/features/onboarding/domain/entities/user_role.dart';

class AppUserModel extends AppUser {
  const AppUserModel({
    required super.fullName,
    required super.email,
    super.id,
    super.patientId,
    super.avatarPath,
    super.role,
    super.professional,
    super.doctorId,
  });

  factory AppUserModel.fromEntity(AppUser user) => AppUserModel(
    id: user.id,
    fullName: user.fullName,
    email: user.email,
    patientId: user.patientId,
    avatarPath: user.avatarPath,
    role: user.role,
    professional: user.professional,
    doctorId: user.doctorId,
  );

  /// The user in a log in response: `{ userId, fullName, email, roles }`.
  factory AppUserModel.fromApi(Map<String, dynamic> json) {
    final role = roleFrom(json['roles']);
    return AppUserModel(
      id: json['userId'] as String? ?? '',
      fullName: json['fullName'] as String? ?? '',
      email: json['email'] as String? ?? '',
      role: role,
      // The server lets professionals log in only once they are approved. It
      // does not return the licence details.
      professional: role == UserRole.pharmacist
          ? ProfessionalProfile(
              application: const LicenceApplication(
                licenceId: '',
                licenceCardName: '',
              ),
              status: LicenceStatus.approved,
              submittedAt: DateTime.now(),
            )
          : null,
    );
  }

  /// The strongest of the server's roles. A user normally has one.
  static UserRole roleFrom(Object? roles) {
    final names = {
      for (final role in (roles as List?) ?? const []) '$role'.toLowerCase(),
    };
    if (names.contains('admin')) return UserRole.admin;
    if (names.contains('pharmacist')) return UserRole.pharmacist;
    return UserRole.patient;
  }

  /// The session saved on the device.
  factory AppUserModel.fromJson(Map<dynamic, dynamic> json) => AppUserModel(
    id: json['id'] as String? ?? '',
    fullName: json['fullName'] as String,
    email: json['email'] as String,
    patientId: json['patientId'] as String? ?? '',
    avatarPath: json['avatarPath'] as String?,
    role: UserRole.values.asNameMap()[json['role']] ?? UserRole.patient,
    professional: _professionalFromJson(json['professional']),
    doctorId: json['doctorId'] as String? ?? '',
  );

  AppUserModel copyWith({
    String? fullName,
    String? email,
    String? patientId,
    ProfessionalProfile? professional,
    String? doctorId,
  }) => AppUserModel(
    id: id,
    fullName: fullName ?? this.fullName,
    email: email ?? this.email,
    patientId: patientId ?? this.patientId,
    avatarPath: avatarPath,
    role: role,
    professional: professional ?? this.professional,
    doctorId: doctorId ?? this.doctorId,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'fullName': fullName,
    'email': email,
    'patientId': patientId,
    'avatarPath': avatarPath,
    'role': role.name,
    'doctorId': doctorId,
    if (professional case final profile?)
      'professional': {
        'licenceId': profile.application.licenceId,
        'pharmacyName': profile.application.pharmacyName,
        'licenceCardName': profile.application.licenceCardName,
        'status': profile.status.name,
        'submittedAt': profile.submittedAt.toIso8601String(),
        'emailVerifiedAt': profile.emailVerifiedAt?.toIso8601String(),
        'reviewNote': profile.reviewNote,
        'reviewedAt': profile.reviewedAt?.toIso8601String(),
      },
  };

  static ProfessionalProfile? _professionalFromJson(Object? json) {
    if (json is! Map) return null;
    final verifiedAt = json['emailVerifiedAt'] as String?;
    return ProfessionalProfile(
      application: LicenceApplication(
        licenceId: json['licenceId'] as String? ?? '',
        pharmacyName: json['pharmacyName'] as String? ?? '',
        licenceCardName: json['licenceCardName'] as String? ?? '',
      ),
      status: LicenceStatus.values.byName(json['status'] as String),
      submittedAt: DateTime.parse(json['submittedAt'] as String),
      emailVerifiedAt: verifiedAt == null ? null : DateTime.parse(verifiedAt),
      reviewNote: json['reviewNote'] as String? ?? '',
      reviewedAt: DateTime.tryParse(json['reviewedAt'] as String? ?? ''),
    );
  }
}
