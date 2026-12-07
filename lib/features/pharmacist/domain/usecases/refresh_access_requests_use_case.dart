import 'package:roshita/features/pharmacist/domain/entities/pharmacy_patient.dart';
import 'package:roshita/features/pharmacist/domain/helpers/patient_session_memory.dart';
import 'package:roshita/features/pharmacist/domain/repos/pharmacist_repo.dart';

/// Asks the server where the requests still waiting for an answer stand, so
/// that a patient's answer shows without opening each request. The server
/// lists no requests a pharmacist sent, so only those sent from this device
/// can be followed.
class RefreshAccessRequestsUseCase {
  const RefreshAccessRequestsUseCase({
    required this.pharmacistRepo,
    required this.patientSessionMemory,
  });

  final PharmacistRepo pharmacistRepo;
  final PatientSessionMemory patientSessionMemory;

  /// Gives back whether any request changed. A request that cannot be read
  /// now keeps its last status.
  Future<bool> call() async {
    final waiting = [
      for (final request in patientSessionMemory.requests)
        if (request.patient.access == PatientAccess.pending)
          request.patient.patientId,
    ];
    var changed = false;
    for (final id in waiting) {
      final found = await pharmacistRepo.findById(id);
      found.fold(
        (_) {},
        (patient) =>
            changed = patientSessionMemory.updateRequest(patient) || changed,
      );
    }
    return changed;
  }
}
