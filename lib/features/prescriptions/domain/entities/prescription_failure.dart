import 'package:roshita/core/errors/failures.dart';

enum PrescriptionError {
  noItems,
  tooManyItems,
  missingDrugName,
  invalidDose,
  missingDoseUnit,
  missingFrequency,
  missingRoute,
  invalidDuration,
  invalidQuantity,
  invalidPatientEmail,
  missingDateOfBirth,
  missingDoctorName,
  invalidDate,
  emptyAccessCode,
  emptyReason,
  reasonTooLong,
  nothingToDispense,
  quantityTooLarge,
  emptyClaimCode,
}

class PrescriptionFailure extends Failure {
  PrescriptionFailure(this.error) : super(error.name);

  final PrescriptionError error;
}
