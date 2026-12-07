import 'package:roshita/core/manager/submission/submission_cubit.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription_draft.dart';
import 'package:roshita/features/prescriptions/domain/usecases/record_prescription_use_case.dart';

/// Sends a new prescription: a doctor's, or one a pharmacist records.
class PrescriptionFormCubit extends SubmissionCubit {
  PrescriptionFormCubit({
    required this.recordPrescriptionUseCase,
  });

  final RecordPrescriptionUseCase recordPrescriptionUseCase;

  Prescription? created;

  Future<void> record(PharmacistPrescriptionDraft draft) => run(
    () => recordPrescriptionUseCase(draft),
    onSuccess: (value) => created = value,
  );
}
