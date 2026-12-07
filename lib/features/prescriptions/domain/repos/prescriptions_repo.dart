import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription_draft.dart';

/// Prescriptions as the signed in user may see them. One the user may not see
/// fails with not found.
abstract class PrescriptionsRepo {
  /// The signed in patient's own, newest first.
  Future<Either<Failure, List<Prescription>>> getPrescriptions();

  Future<Either<Failure, Prescription>> getPrescription(String id);

  /// What the signed in doctor or pharmacist recorded, newest first.
  Future<Either<Failure, List<Prescription>>> getCreatedByMe();

  /// A linked patient's prescriptions, for their doctor.
  Future<Either<Failure, List<Prescription>>> getPatientPrescriptions(
    String patientProfileId,
  );

  Future<Either<Failure, Prescription>> record(
    PharmacistPrescriptionDraft draft,
  );

  /// Gives the pharmacist access to the prescription with [accessCode].
  Future<Either<Failure, Prescription>> open(String accessCode);

  Future<Either<Failure, Prescription>> cancel(String id, String reason);

  Future<Either<Failure, DispensingRecord>> dispense(
    String id,
    List<DispenseLine> lines, {
    String notes = '',
  });

  Future<Either<Failure, List<DispensingRecord>>> getDispensings(String id);
}
