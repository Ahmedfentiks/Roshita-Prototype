import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/pharmacist/domain/entities/pharmacy_patient.dart';
import 'package:roshita/features/pharmacist/domain/repos/pharmacist_repo.dart';
import 'package:roshita/features/pharmacist/domain/helpers/patient_session_memory.dart';

/// Asks a patient to share their medical profile.
class RequestPatientAccessUseCase {
  const RequestPatientAccessUseCase({
    required this.pharmacistRepo,
    required this.patientSessionMemory,
  });

  final PharmacistRepo pharmacistRepo;
  final PatientSessionMemory patientSessionMemory;

  Future<Either<Failure, SentAccessRequest>> call(FoundPatient patient) async {
    final sent = await pharmacistRepo.requestAccess(patient.patientId);
    return sent.map((requestedAt) {
      final waiting = FoundPatient(
        patientId: patient.patientId,
        fullName: patient.fullName,
        access: PatientAccess.pending,
      );
      final request = SentAccessRequest(
        patient: waiting,
        requestedAt: requestedAt,
      );
      patientSessionMemory
        ..addRequest(request)
        ..remember(waiting);
      return request;
    });
  }
}
