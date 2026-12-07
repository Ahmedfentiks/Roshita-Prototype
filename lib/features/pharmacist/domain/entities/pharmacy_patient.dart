import 'package:equatable/equatable.dart';

/// This pharmacist's own access to a patient's medical profile.
enum PatientAccess {
  none,
  pending,
  authorized,
  rejected,
  revoked,

  /// A status this app does not know. It grants nothing.
  unknown;

  bool get isGranted => this == PatientAccess.authorized;

  /// Whether a new request may be sent.
  bool get canRequest =>
      this == PatientAccess.none ||
      this == PatientAccess.rejected ||
      this == PatientAccess.revoked;
}

/// A patient found by their ID or QR code. Finding them grants nothing.
class FoundPatient extends Equatable {
  const FoundPatient({
    required this.patientId,
    required this.fullName,
    required this.access,
  });

  /// The patient's account ID, which their QR code holds.
  final String patientId;
  final String fullName;
  final PatientAccess access;

  @override
  List<Object?> get props => [patientId, fullName, access];
}

/// An access request sent while the app has been open. The server has no list
/// of a pharmacist's requests, so only these can be followed.
class SentAccessRequest extends Equatable {
  const SentAccessRequest({required this.patient, required this.requestedAt});

  final FoundPatient patient;
  final DateTime requestedAt;

  @override
  List<Object?> get props => [patient, requestedAt];
}

/// A patient who has approved this pharmacist.
class ApprovedPatient extends Equatable {
  const ApprovedPatient({
    required this.patientId,
    required this.fullName,
    required this.approvedAt,
    this.prescriptionCount = 0,
    this.lastPrescriptionAt,
  });

  final String patientId;
  final String fullName;
  final DateTime approvedAt;
  final int prescriptionCount;
  final DateTime? lastPrescriptionAt;

  @override
  List<Object?> get props => [
    patientId,
    fullName,
    approvedAt,
    prescriptionCount,
    lastPrescriptionAt,
  ];
}

class RecordedAllergy extends Equatable {
  const RecordedAllergy({required this.name, this.severity, this.reaction});

  final String name;

  /// As the patient reported it, such as "Severe". Null when unknown.
  final String? severity;
  final String? reaction;

  @override
  List<Object?> get props => [name, severity, reaction];
}

/// What an approving patient's stored medical profile holds.
class SharedMedicalProfile extends Equatable {
  const SharedMedicalProfile({
    required this.patientId,
    required this.fullName,
    required this.approvedAt,
    this.dateOfBirth,
    this.age,
    this.biologicalSex,
    this.isPregnant,
    this.allergies = const [],
    this.conditions = const [],
  });

  final String patientId;
  final String fullName;
  final DateTime approvedAt;
  final DateTime? dateOfBirth;
  final int? age;
  final String? biologicalSex;

  /// Null when the patient has not said.
  final bool? isPregnant;
  final List<RecordedAllergy> allergies;
  final List<String> conditions;

  @override
  List<Object?> get props => [
    patientId,
    fullName,
    approvedAt,
    dateOfBirth,
    age,
    biologicalSex,
    isPregnant,
    allergies,
    conditions,
  ];
}
