import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/core/utils/network/api_exception.dart';
import 'package:roshita/features/medications/domain/entities/medication.dart';
import 'package:roshita/features/medications/domain/repos/medications_repo/medications_repo.dart';
import 'package:roshita/features/prescriptions/domain/repos/prescriptions_repo.dart';

/// The API has no list of medications: they are the lines of the patient's
/// prescriptions.
class MedicationsRepoImpl implements MedicationsRepo {
  const MedicationsRepoImpl({required this.prescriptionsRepo});

  final PrescriptionsRepo prescriptionsRepo;

  @override
  Future<Either<Failure, List<Medication>>> getMedications() async {
    final prescriptions = await prescriptionsRepo.getPrescriptions();
    return prescriptions.map((prescriptions) {
      final medications = [
        for (final prescription in prescriptions)
          for (final item in prescription.items)
            Medication.fromItem(prescription, item),
      ];
      // Current ones first, each group newest first. The sort is stable.
      return [
        ...medications.where((medication) => medication.isActive),
        ...medications.where((medication) => !medication.isActive),
      ];
    });
  }

  @override
  Future<Either<Failure, Medication>> getMedication(String id) async {
    final all = await getMedications();
    return all.flatMap((medications) {
      for (final medication in medications) {
        if (medication.id == id) return right(medication);
      }
      return left(ServerFailure(ApiErrorKind.notFound));
    });
  }
}
