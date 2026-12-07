import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/drug_safety/domain/entities/safety_analysis.dart';

abstract class SafetyAnalysisRepo {
  /// Checks a prescription against DrugBank and the patient's record. A doctor
  /// needs a link with the patient that is still active.
  Future<Either<Failure, SafetyAnalysis>> analyze(String prescriptionId);
}
