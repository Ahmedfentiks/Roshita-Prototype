import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/alternative_medications/domain/entities/alternatives.dart';

abstract class AlternativesRepo {
  /// What could replace a DrugBank drug, best matches on strength, form and
  /// route first.
  Future<Either<Failure, AlternativeCandidates>> getCandidates(
    String drugBankId, {
    String? strength,
    String? dosageForm,
    String? route,
  });

  /// What could replace an Egyptian product. [drugBankId] is that of its
  /// first identified ingredient, or empty.
  Future<Either<Failure, AlternativeCandidates>> getProductCandidates(
    String productId, {
    String drugBankId = '',
  });
}
