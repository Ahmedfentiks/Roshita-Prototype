import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/medications/domain/entities/medication.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription_details.dart';
import 'package:roshita/features/prescriptions/domain/repos/prescriptions_repo.dart';

/// A patient's prescription with its medications, in the order written.
class GetPrescriptionDetailsUseCase {
  const GetPrescriptionDetailsUseCase({required this.prescriptionsRepo});

  final PrescriptionsRepo prescriptionsRepo;

  Future<Either<Failure, PrescriptionDetails>> call(String id) async {
    final prescription = await prescriptionsRepo.getPrescription(id);
    return prescription.map(
      (prescription) => PrescriptionDetails(
        prescription: prescription,
        medications: [
          for (final item in prescription.items)
            Medication.fromItem(prescription, item),
        ],
      ),
    );
  }
}
