part of 'drug_search_cubit.dart';

class DrugSearchState extends Equatable {
  const DrugSearchState({
    this.query = '',
    this.results = const [],
    this.products = const [],
    this.status,
    this.isSearching = false,
    this.failure,
  });

  final String query;

  /// DrugBank drugs. When Egyptian products were found these are the drugs
  /// their ingredients matched.
  final List<DrugSummary> results;

  /// Egyptian products, for choosing what to prescribe.
  final List<EgyptianProduct> products;

  /// What the Egyptian catalog said. Null from a server without it.
  final CatalogStatus? status;
  final bool isSearching;
  final Failure? failure;

  @override
  List<Object?> get props => [
    query,
    results,
    products,
    status,
    isSearching,
    failure,
  ];
}
