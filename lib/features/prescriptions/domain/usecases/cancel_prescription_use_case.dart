import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription.dart';
import 'package:roshita/features/prescriptions/domain/repos/prescriptions_repo.dart';
import 'package:roshita/features/prescriptions/domain/helpers/prescription_rules.dart';
import 'package:roshita/features/prescriptions/domain/usecases/refused_prescription.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription_failure.dart';

class CancelPrescriptionUseCase {
  const CancelPrescriptionUseCase({required this.prescriptionsRepo});

  final PrescriptionsRepo prescriptionsRepo;

  Future<Either<Failure, Prescription>> call(String id, String reason) async {
    final text = reason.trim();
    if (text.isEmpty) return refusedPrescription(PrescriptionError.emptyReason);
    if (text.length > PrescriptionRules.maxReasonLength) {
      return refusedPrescription(PrescriptionError.reasonTooLong);
    }
    return prescriptionsRepo.cancel(id, text);
  }
}
