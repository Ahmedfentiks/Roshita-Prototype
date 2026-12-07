import 'package:roshita/core/manager/submission/submission_cubit.dart';
import 'package:roshita/features/pharmacist/domain/entities/pharmacy_patient.dart';
import 'package:roshita/features/pharmacist/domain/usecases/find_patient_use_case.dart';

/// Finds a patient by ID or QR code. [found] is set before success.
class FindPatientCubit extends SubmissionCubit {
  FindPatientCubit({required this.findPatientUseCase});

  final FindPatientUseCase findPatientUseCase;
  FoundPatient? found;

  /// Shows the found patient as waiting, once a request has been sent.
  void markRequested() {
    final patient = found;
    if (patient == null) return;
    found = FoundPatient(
      patientId: patient.patientId,
      fullName: patient.fullName,
      access: PatientAccess.pending,
    );
  }

  Future<void> byId(String id) => run(
    () => findPatientUseCase.byId(id),
    onSuccess: (patient) => found = patient,
  );

  Future<void> byQr(String payload) => run(
    () => findPatientUseCase.byQr(payload),
    onSuccess: (patient) => found = patient,
  );
}
