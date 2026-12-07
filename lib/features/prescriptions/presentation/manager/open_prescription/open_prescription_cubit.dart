import 'package:roshita/core/manager/submission/submission_cubit.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription.dart';
import 'package:roshita/features/prescriptions/domain/usecases/open_prescription_use_case.dart';

/// Opens a prescription with the code the patient gives.
class OpenPrescriptionCubit extends SubmissionCubit {
  OpenPrescriptionCubit({required this.openPrescriptionUseCase});

  final OpenPrescriptionUseCase openPrescriptionUseCase;

  Prescription? opened;

  Future<void> open(String code) => run(
    () => openPrescriptionUseCase(code),
    onSuccess: (value) => opened = value,
  );
}
