import 'package:roshita/core/errors/failure_messages.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/core/utils/theme/status_colors.dart';
import 'package:roshita/features/pharmacist/domain/entities/pharmacist_failure.dart';
import 'package:roshita/features/pharmacist/domain/entities/pharmacy_patient.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription.dart';
import 'package:roshita/l10n/app_localizations.dart';

/// A short remark shown as a colored chip.
typedef PharmacistChip = ({String label, StatusTone tone});

/// Keeps a code or an ID left to right inside right to left text.
String leftToRight(String value) => '\u2066$value\u2069';

extension PharmacistLabels on AppLocalizations {
  String pharmacistMessage(Failure failure) => switch (failure) {
    PharmacistFailure(:final error) => switch (error) {
      PharmacistError.emptyPatientId => errorEmptyPatientId,
      PharmacistError.invalidPatientId => errorInvalidPatientId,
      PharmacistError.doctorNumber => errorDoctorNumber,
      PharmacistError.notOnServer => errorNotOnServer,
      PharmacistError.noMedication => errorChooseMedication,
    },
    _ => describe(failure),
  };

  PharmacistChip accessChip(PatientAccess access) => switch (access) {
    PatientAccess.authorized => (label: accessGranted, tone: StatusTone.safe),
    PatientAccess.pending => (label: accessPending, tone: StatusTone.moderate),
    PatientAccess.rejected => (
      label: accessDeclined,
      tone: StatusTone.critical,
    ),
    PatientAccess.revoked => (label: accessRevoked, tone: StatusTone.critical),
    PatientAccess.none ||
    PatientAccess.unknown => (label: accessNone, tone: StatusTone.missing),
  };

  /// Where a recorded prescription stands.
  PharmacistChip prescriptionChip(Prescription prescription) {
    if (prescription.isCancelled) {
      return (label: chipCancelled, tone: StatusTone.missing);
    }
    return prescription.canDispense
        ? (label: chipToDispense, tone: StatusTone.minor)
        : (label: chipDispensed, tone: StatusTone.safe);
  }
}
