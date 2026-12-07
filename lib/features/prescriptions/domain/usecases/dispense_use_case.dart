import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription_draft.dart';
import 'package:roshita/features/prescriptions/domain/repos/prescriptions_repo.dart';
import 'package:roshita/features/prescriptions/domain/usecases/refused_prescription.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription_failure.dart';

/// Hands out part or all of a prescription. The total can never pass what was
/// prescribed.
class DispenseUseCase {
  const DispenseUseCase({required this.prescriptionsRepo});

  final PrescriptionsRepo prescriptionsRepo;

  Future<Either<Failure, DispensingRecord>> call(
    Prescription prescription,
    Map<String, double> quantities, {
    String notes = '',
  }) async {
    final lines = <DispenseLine>[];
    for (final MapEntry(key: itemId, value: quantity) in quantities.entries) {
      if (quantity <= 0) continue;
      final item = prescription.item(itemId);
      if (item == null) continue;
      final remaining = item.remainingQuantity;
      if (remaining != null && quantity > remaining) {
        return refusedPrescription(PrescriptionError.quantityTooLarge);
      }
      lines.add(DispenseLine(itemId: itemId, quantity: quantity));
    }
    if (lines.isEmpty) {
      return refusedPrescription(PrescriptionError.nothingToDispense);
    }
    return prescriptionsRepo.dispense(prescription.id, lines, notes: notes);
  }
}
