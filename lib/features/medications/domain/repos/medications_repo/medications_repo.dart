import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/medications/domain/entities/medication.dart';

abstract class MedicationsRepo {
  /// All the patient's prescribed medications, current ones first.
  Future<Either<Failure, List<Medication>>> getMedications();

  Future<Either<Failure, Medication>> getMedication(String id);
}
