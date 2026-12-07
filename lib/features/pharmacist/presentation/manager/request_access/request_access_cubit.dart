import 'package:roshita/core/manager/submission/submission_cubit.dart';
import 'package:roshita/features/pharmacist/domain/entities/pharmacy_patient.dart';
import 'package:roshita/features/pharmacist/domain/usecases/request_patient_access_use_case.dart';

/// Sends an access request.
class RequestAccessCubit extends SubmissionCubit {
  RequestAccessCubit({required this.requestPatientAccessUseCase});

  final RequestPatientAccessUseCase requestPatientAccessUseCase;

  Future<void> request(FoundPatient patient) =>
      run(() => requestPatientAccessUseCase(patient));
}
