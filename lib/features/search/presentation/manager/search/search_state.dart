part of 'search_cubit.dart';

enum SearchStatus {
  /// The scope needs a longer query.
  waiting,
  loading,
  loaded,
  failed,
}

class SearchState extends Equatable {
  const SearchState({
    required this.scope,
    this.query = '',
    this.status = SearchStatus.loading,
    this.results = const [],
    this.failure,
  });

  final SearchScope scope;
  final String query;
  final SearchStatus status;
  final List<SearchResult> results;
  final Failure? failure;

  @override
  List<Object?> get props => [scope, query, status, results, failure];
}
