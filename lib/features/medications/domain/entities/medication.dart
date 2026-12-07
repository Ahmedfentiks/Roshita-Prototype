import 'package:equatable/equatable.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription.dart';

enum MedicationStatus { active, previous }

/// A medication from one of the patient's prescriptions.
class Medication extends Equatable {
  const Medication({
    required this.id,
    required this.prescriptionId,
    required this.name,
    required this.strength,
    required this.frequency,
    required this.route,
    required this.startedOn,
    required this.status,
    this.endsOn,
    this.instructions,
    this.drugBankId,
    this.doctorName = '',
  });

  /// Made from line [item] of [prescription].
  factory Medication.fromItem(
    Prescription prescription,
    PrescriptionItem item, {
    DateTime? today,
  }) {
    final now = today ?? DateTime.now();
    final day = DateTime(now.year, now.month, now.day);
    final endsOn = item.durationDays == null
        ? null
        : prescription.issuedOn.add(Duration(days: item.durationDays! - 1));
    final ended = endsOn != null && endsOn.isBefore(day);
    final stopped =
        prescription.isCancelled ||
        item.dispensingStatus == DispensingStatus.fullyDispensed && ended;
    return Medication(
      id: item.id,
      prescriptionId: prescription.id,
      name: item.name,
      strength: item.strength,
      frequency: item.frequency,
      route: item.route,
      instructions: item.instructions,
      startedOn: prescription.issuedOn,
      endsOn: endsOn,
      drugBankId: item.drugBankId,
      doctorName: prescription.doctorName,
      status: stopped || ended
          ? MedicationStatus.previous
          : MedicationStatus.active,
    );
  }

  /// The prescription line it comes from.
  final String id;
  final String prescriptionId;
  final String name;

  /// As prescribed, such as "500 mg".
  final String strength;

  /// As prescribed, such as "Every 8 hours".
  final String frequency;
  final String route;
  final String? instructions;
  final DateTime startedOn;

  /// Null when no duration was prescribed.
  final DateTime? endsOn;
  final MedicationStatus status;
  final String? drugBankId;
  final String doctorName;

  bool get isActive => status == MedicationStatus.active;

  /// For example "Amoxicillin 500 mg".
  String get fullName => '$name $strength';

  @override
  List<Object?> get props => [
    id,
    prescriptionId,
    name,
    strength,
    frequency,
    route,
    instructions,
    startedOn,
    endsOn,
    status,
    drugBankId,
    doctorName,
  ];
}
