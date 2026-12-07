import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription.dart';
import 'package:roshita/features/prescriptions/domain/repos/prescriptions_repo.dart';
import 'package:roshita/features/prescriptions/domain/helpers/prescription_rules.dart';
import 'package:roshita/features/prescriptions/domain/usecases/refused_prescription.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription_failure.dart';

class OpenPrescriptionUseCase {
  const OpenPrescriptionUseCase({required this.prescriptionsRepo});

  final PrescriptionsRepo prescriptionsRepo;

  Future<Either<Failure, Prescription>> call(String accessCode) async {
    final code = PrescriptionRules.normalizeCode(accessCode);
    if (code.isEmpty || code.length > PrescriptionRules.maxAccessCodeLength) {
      return refusedPrescription(PrescriptionError.emptyAccessCode);
    }
    return prescriptionsRepo.open(code);
  }
}
