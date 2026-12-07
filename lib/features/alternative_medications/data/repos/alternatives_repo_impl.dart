import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/core/errors/guard.dart';
import 'package:roshita/features/alternative_medications/data/datasource/remote/alternatives_remote.dart';
import 'package:roshita/features/alternative_medications/domain/entities/alternatives.dart';
import 'package:roshita/features/alternative_medications/domain/repos/alternatives_repo.dart';

class AlternativesRepoImpl implements AlternativesRepo {
  const AlternativesRepoImpl({required this.alternativesRemote});

  final AlternativesRemote alternativesRemote;

  @override
  Future<Either<Failure, AlternativeCandidates>> getCandidates(
    String drugBankId, {
    String? strength,
    String? dosageForm,
    String? route,
  }) => guard(
    () => alternativesRemote.fetchCandidates(
      drugBankId,
      strength: strength,
      dosageForm: dosageForm,
      route: route,
    ),
  );

  @override
  Future<Either<Failure, AlternativeCandidates>> getProductCandidates(
    String productId, {
    String drugBankId = '',
  }) => guard(
    () => alternativesRemote.fetchProductCandidates(
      productId,
      drugBankId: drugBankId,
    ),
  );
}
