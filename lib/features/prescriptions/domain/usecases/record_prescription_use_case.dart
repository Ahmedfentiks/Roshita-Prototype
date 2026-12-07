import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/core/utils/validators.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription_draft.dart';
import 'package:roshita/features/prescriptions/domain/repos/prescriptions_repo.dart';
import 'package:roshita/features/prescriptions/domain/helpers/prescription_rules.dart';
import 'package:roshita/features/prescriptions/domain/usecases/refused_prescription.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription_failure.dart';

class RecordPrescriptionUseCase {
  const RecordPrescriptionUseCase({required this.prescriptionsRepo});

  final PrescriptionsRepo prescriptionsRepo;

  Future<Either<Failure, Prescription>> call(
    PharmacistPrescriptionDraft draft,
  ) async {
    final byDetails = draft.patientId == null;
    final error = byDetails && !Validators.isValidEmail(draft.patientEmail)
        ? PrescriptionError.invalidPatientEmail
        : byDetails && draft.patientDateOfBirth == null
        ? PrescriptionError.missingDateOfBirth
        : draft.doctorName.trim().isEmpty
        ? PrescriptionError.missingDoctorName
        : !PrescriptionRules.isAllowedDate(
            draft.prescriptionDate,
            DateTime.now(),
          )
        ? PrescriptionError.invalidDate
        : PrescriptionRules.checkItems(draft.items);
    if (error != null) return refusedPrescription(error);
    return prescriptionsRepo.record(draft);
  }
}
