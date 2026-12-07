import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/core/errors/guard.dart';
import 'package:roshita/features/drug_safety/data/datasource/remote/safety_analysis_remote.dart';
import 'package:roshita/features/drug_safety/domain/entities/safety_analysis.dart';
import 'package:roshita/features/drug_safety/domain/repos/safety_analysis_repo.dart';

class SafetyAnalysisRepoImpl implements SafetyAnalysisRepo {
  const SafetyAnalysisRepoImpl({required this.safetyAnalysisRemote});

  final SafetyAnalysisRemote safetyAnalysisRemote;

  @override
  Future<Either<Failure, SafetyAnalysis>> analyze(String prescriptionId) =>
      guard(() => safetyAnalysisRemote.analyze(prescriptionId));
}
