import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/medications/domain/repos/drug_catalog_repo/drug_catalog_repo.dart';
import 'package:roshita/features/search/domain/entities/search_result.dart';
import 'package:roshita/features/search/domain/entities/search_scope.dart';

/// The search of one role.
///
/// The API only searches drugs and a pharmacist's patients. Everything else is
/// filtered on the device, over the lists the role may already read. Such a
/// list is read once and kept until [refresh].
abstract class RoleSearchUseCase {
  RoleSearchUseCase({required this.drugCatalogRepo});

  final DrugCatalogRepo drugCatalogRepo;
  final Map<SearchScope, List<Object>> _lists = {};

  /// In the order they are offered. The first one is chosen at the start.
  List<SearchScope> get scopes;

  /// How many characters [scope] needs before there is anything to search.
  int minLength(SearchScope scope) =>
      scope == SearchScope.drugs ? DrugCatalogRepo.minQueryLength : 0;

  Future<Either<Failure, List<SearchResult>>> call(
    SearchScope scope,
    String query,
  );

  /// Forgets the lists, so that they are read again.
  void refresh() => _lists.clear();

  Future<Either<Failure, List<SearchResult>>> drugs(String query) async {
    final found = await drugCatalogRepo.search(query);
    return found.map((list) => [for (final drug in list) DrugResult(drug)]);
  }

  /// The items of a list whose [texts] hold [query]. An empty query keeps
  /// them all.
  Future<Either<Failure, List<SearchResult>>> filtered<T extends Object>(
    SearchScope scope,
    String query, {
    required Future<Either<Failure, List<T>>> Function() read,
    required Iterable<String?> Function(T item) texts,
    required SearchResult Function(T item) result,
  }) async {
    var items = _lists[scope]?.cast<T>();
    if (items == null) {
      final loaded = await read();
      final failure = loaded.fold((failure) => failure, (_) => null);
      if (failure != null) return left(failure);
      items = loaded.getOrElse(() => const []);
      _lists[scope] = items;
    }
    final needle = query.trim().toLowerCase();
    return right([
      for (final item in items)
        if (needle.isEmpty ||
            texts(item).any(
              (text) => text != null && text.toLowerCase().contains(needle),
            ))
          result(item),
    ]);
  }
}
