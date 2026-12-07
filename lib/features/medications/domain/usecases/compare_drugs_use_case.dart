import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/medications/domain/entities/drug.dart';
import 'package:roshita/features/medications/domain/repos/drug_catalog_repo/drug_catalog_repo.dart';

/// Reads two drugs to show side by side. Both must arrive.
class CompareDrugsUseCase {
  const CompareDrugsUseCase({required this.drugCatalogRepo});

  final DrugCatalogRepo drugCatalogRepo;

  Future<Either<Failure, (DrugDetails, DrugDetails)>> call(
    String first,
    String second,
  ) async {
    final one = await drugCatalogRepo.getDetails(first);
    final two = await drugCatalogRepo.getDetails(second);
    return one.fold(left, (a) => two.map((b) => (a, b)));
  }
}
