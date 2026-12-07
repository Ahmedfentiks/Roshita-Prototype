import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/pharmacist/domain/entities/pharmacy_activity.dart';
import 'package:roshita/features/pharmacist/domain/entities/pharmacy_patient.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription.dart';

/// The pharmacist's own part of the API.
abstract class PharmacistRepo {
  Future<Either<Failure, DailyDashboard>> getDashboard();

  Future<Either<Failure, FoundPatient>> findById(String patientId);

  Future<Either<Failure, FoundPatient>> findByQr(String payload);

  /// Asks the patient to share their medical profile. Returns when it was
  /// sent.
  Future<Either<Failure, DateTime>> requestAccess(String patientId);

  /// Patients who have approved this pharmacist.
  /// [search] is part of a name, or an exact patient ID.
  Future<Either<Failure, List<ApprovedPatient>>> getApprovedPatients({
    String search = '',
  });

  Future<Either<Failure, SharedMedicalProfile>> getProfile(String patientId);

  Future<Either<Failure, List<Prescription>>> getPatientPrescriptions(
    String patientId,
  );
}
