import 'package:dio/dio.dart';
import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/core/errors/guard.dart';
import 'package:roshita/features/medications/data/datasource/remote/drugs_remote.dart';
import 'package:roshita/features/medications/domain/entities/drug.dart';
import 'package:roshita/features/medications/domain/entities/egyptian_product.dart';
import 'package:roshita/features/medications/domain/repos/drug_catalog_repo/drug_catalog_repo.dart';

class DrugCatalogRepoImpl implements DrugCatalogRepo {
  DrugCatalogRepoImpl({required this.drugsRemote});

  /// How many searches, and how many drugs, are kept while the app runs. The
  /// database does not change under the app, and asking again takes long.
  static const maxKept = 50;

  final DrugsRemote drugsRemote;
  final _searches = <String, DrugSearchResult>{};
  final _details = <String, DrugDetails>{};

  /// Searches on their way, so that the same one is not sent twice.
  final _pending = <String, Future<Either<Failure, DrugSearchResult>>>{};
  ({String key, CancelToken token})? _latest;

  @override
  Future<Either<Failure, List<DrugSummary>>> search(String query) async =>
      (await searchCatalog(query)).map((result) => result.drugs);

  @override
  Future<Either<Failure, DrugSearchResult>> searchCatalog(String query) {
    final text = query.trim();
    // Too short for the server: nothing matches yet.
    if (text.length < DrugCatalogRepo.minQueryLength) {
      return Future.value(right(const DrugSearchResult()));
    }
    final key = text.toLowerCase();
    if (_searches[key] case final kept?) return Future.value(right(kept));
    if (_pending[key] case final waiting?) return waiting;

    // What was asked before is out of date, and would slow this one down.
    if (_latest case final older?) {
      older.token.cancel();
      _pending.remove(older.key);
    }
    final token = CancelToken();
    _latest = (key: key, token: token);
    return _pending[key] = _send(key, text, token);
  }

  Future<Either<Failure, DrugSearchResult>> _send(
    String key,
    String text,
    CancelToken token,
  ) async {
    final result = await guard(
      () => drugsRemote.searchCatalog(text, cancel: token),
    );
    if (!token.isCancelled) {
      _pending.remove(key);
      // A failure is asked for again next time. So is a catalog that could
      // not be read, which may be back in a moment.
      result.forEach((found) {
        if (found.status != CatalogStatus.unavailable) {
          _keep(_searches, key, found);
        }
      });
    }
    return result;
  }

  @override
  Future<Either<Failure, DrugDetails>> getDetails(String drugBankId) async {
    final id = drugBankId.trim().toUpperCase();
    if (_details[id] case final kept?) return right(kept);
    final result = await guard(() => drugsRemote.fetchDetails(id));
    result.forEach((drug) => _keep(_details, id, drug));
    return result;
  }

  static void _keep<T>(Map<String, T> kept, String key, T value) {
    kept[key] = value;
    // The oldest goes first.
    if (kept.length > maxKept) kept.remove(kept.keys.first);
  }
}
