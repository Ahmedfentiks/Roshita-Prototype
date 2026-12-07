import 'package:equatable/equatable.dart';
import 'package:roshita/features/medications/domain/entities/medication.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription.dart';

/// A prescription together with the medications written on it.
class PrescriptionDetails extends Equatable {
  const PrescriptionDetails({
    required this.prescription,
    required this.medications,
  });

  final Prescription prescription;
  final List<Medication> medications;

  @override
  List<Object?> get props => [prescription, medications];
}
