import 'package:roshita/core/errors/failure_messages.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription_failure.dart';
import 'package:roshita/l10n/app_localizations.dart';

extension PrescriptionLabels on AppLocalizations {
  String prescriptionFailureMessage(Failure failure) => switch (failure) {
    PrescriptionFailure(:final error) => switch (error) {
      PrescriptionError.noItems => errorNoMedications,
      PrescriptionError.tooManyItems => errorTooManyItems,
      PrescriptionError.missingDrugName => errorMissingDrugName,
      PrescriptionError.invalidDose => errorInvalidDose,
      PrescriptionError.missingDoseUnit => errorMissingDoseUnit,
      PrescriptionError.missingFrequency => errorMissingFrequency,
      PrescriptionError.missingRoute => errorMissingRoute,
      PrescriptionError.invalidDuration => errorInvalidDuration,
      PrescriptionError.invalidQuantity => errorInvalidQuantity,
      PrescriptionError.invalidPatientEmail => errorInvalidEmail,
      PrescriptionError.missingDateOfBirth => errorMissingDateOfBirth,
      PrescriptionError.missingDoctorName => errorMissingDoctorName,
      PrescriptionError.invalidDate => errorInvalidPrescriptionDate,
      PrescriptionError.emptyAccessCode => errorEmptyAccessCode,
      PrescriptionError.emptyReason => errorEmptyReason,
      PrescriptionError.reasonTooLong => errorReasonTooLong,
      PrescriptionError.nothingToDispense => errorNothingToDispense,
      PrescriptionError.quantityTooLarge => errorQuantityTooLarge,
      PrescriptionError.emptyClaimCode => errorEmptyClaimCode,
    },
    _ => describe(failure),
  };

  String sourceLabel(PrescriptionSource source) => switch (source) {
    PrescriptionSource.doctorManualEntry => sourceDoctor,
    PrescriptionSource.pharmacistPaper => sourcePaper,
    PrescriptionSource.pharmacistElectronic => sourceElectronic,
    PrescriptionSource.unknown => sourceUnknown,
  };

  String dispensingLabel(DispensingStatus status) => switch (status) {
    DispensingStatus.notDispensed => notDispensed,
    DispensingStatus.partiallyDispensed => partiallyDispensed,
    DispensingStatus.fullyDispensed => fullyDispensed,
    DispensingStatus.quantityNotSpecified => quantityNotSpecified,
  };

  /// For example "500 mg  •  Every 8 hours  •  Oral  •  7 days".
  String itemSummary(PrescriptionItem item) => [
    item.strength,
    if (item.frequency.isNotEmpty) item.frequency,
    if (item.route.isNotEmpty) item.route,
    if (item.durationDays case final days?) durationDays(days),
  ].join('  •  ');

  /// For example "14 of 21 capsule left".
  String? itemQuantity(PrescriptionItem item) {
    final quantity = item.quantity;
    if (quantity == null) return null;
    final unit = item.quantityUnit ?? '';
    return quantityLeft(
      formatAmount(item.remainingQuantity ?? quantity),
      formatAmount(quantity),
      unit,
    ).trim();
  }
}
