import 'package:equatable/equatable.dart';
import 'package:roshita/features/medications/domain/entities/drug.dart';
import 'package:roshita/features/medications/domain/entities/medication.dart';
import 'package:roshita/features/pharmacist/domain/entities/pharmacy_patient.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription.dart';

/// One match of a search.
sealed class SearchResult extends Equatable {
  const SearchResult();
}

/// A patient who approved the pharmacist.
final class ApprovedPatientResult extends SearchResult {
  const ApprovedPatientResult(this.patient);

  final ApprovedPatient patient;

  @override
  List<Object?> get props => [patient];
}

final class PrescriptionResult extends SearchResult {
  const PrescriptionResult(this.prescription);

  final Prescription prescription;

  @override
  List<Object?> get props => [prescription];
}

final class MedicationResult extends SearchResult {
  const MedicationResult(this.medication);

  final Medication medication;

  @override
  List<Object?> get props => [medication];
}

final class DrugResult extends SearchResult {
  const DrugResult(this.drug);

  final DrugSummary drug;

  @override
  List<Object?> get props => [drug];
}
