import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/medications/domain/entities/drug.dart';
import 'package:roshita/features/medications/domain/entities/egyptian_product.dart';

/// DrugBank and the Egyptian drug catalog, as the API serves them to signed in
/// users.
abstract class DrugCatalogRepo {
  /// The server needs at least this many characters.
  static const minQueryLength = 2;

  /// The DrugBank drugs of a search. When only Egyptian products were found,
  /// these are the drugs their ingredients matched.
  Future<Either<Failure, List<DrugSummary>>> search(String query);

  /// The same search with what the Egyptian catalog found, for choosing a
  /// medicine to prescribe.
  Future<Either<Failure, DrugSearchResult>> searchCatalog(String query);

  Future<Either<Failure, DrugDetails>> getDetails(String drugBankId);
}
