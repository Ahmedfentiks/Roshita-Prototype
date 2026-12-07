import 'package:equatable/equatable.dart';
import 'package:roshita/features/authentication/domain/entities/professional_profile.dart';
import 'package:roshita/features/onboarding/domain/entities/user_role.dart';

class AppUser extends Equatable {
  const AppUser({
    required this.fullName,
    required this.email,
    this.id = '',
    this.patientId = '',
    this.avatarPath,
    this.role = UserRole.patient,
    this.professional,
    this.doctorId = '',
  });

  /// The account's ID on the server.
  final String id;

  final String fullName;
  final String email;

  /// The patient's profile ID, which a doctor enters to link with them. Empty
  /// for other accounts, and until the patient has created a profile.
  final String patientId;

  /// Asset path of the profile picture, when there is one.
  final String? avatarPath;

  final UserRole role;

  /// The licence of a professional account.
  final ProfessionalProfile? professional;

  /// The doctor's profile ID on the server, when known. The API does not
  /// tell a doctor their own, so it is often empty.
  final String doctorId;

  String get firstName => fullName.trim().split(RegExp(r'\s+')).first;

  /// The first name without a leading "Dr.", which greetings add themselves.
  String get givenName => fullName
      .trim()
      .replaceFirst(RegExp(r'^(dr\.?|د\.)\s+', caseSensitive: false), '')
      .split(RegExp(r'\s+'))
      .first;

  bool get isPharmacist => role == UserRole.pharmacist;


  bool get isAdmin => role == UserRole.admin;

  /// Pharmacists and doctors, who both need a checked licence.
  bool get isProfessional => isPharmacist;

  /// Whether the patient has finished the medical profile.
  bool get hasProfile => patientId.isNotEmpty;

  /// Clinical tools stay locked until the licence is approved. The server
  /// only lets approved professionals log in.
  bool get hasClinicalAccess =>
      isProfessional && professional?.status == LicenceStatus.approved;

  @override
  List<Object?> get props => [
    id,
    fullName,
    email,
    patientId,
    avatarPath,
    role,
    professional,
    doctorId,
  ];
}
