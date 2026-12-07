import 'package:roshita/core/manager/submission/submission_cubit.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription.dart';
import 'package:roshita/features/prescriptions/domain/usecases/cancel_prescription_use_case.dart';
import 'package:roshita/features/prescriptions/domain/usecases/dispense_use_case.dart';

/// Hands out medications, or cancels the prescription.
class PrescriptionActionCubit extends SubmissionCubit {
  PrescriptionActionCubit({
    required this.dispenseUseCase,
    required this.cancelPrescriptionUseCase,
  });

  final DispenseUseCase dispenseUseCase;
  final CancelPrescriptionUseCase cancelPrescriptionUseCase;

  Future<void> dispense(
    Prescription prescription,
    Map<String, double> quantities, {
    String notes = '',
  }) => run(() => dispenseUseCase(prescription, quantities, notes: notes));

  Future<void> cancel(String id, String reason) =>
      run(() => cancelPrescriptionUseCase(id, reason));
}
