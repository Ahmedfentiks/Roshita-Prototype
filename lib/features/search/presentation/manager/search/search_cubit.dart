import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/features/search/domain/entities/search_scope.dart';
import 'package:roshita/features/search/domain/usecases/role_search_use_case.dart';
import 'package:equatable/equatable.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/search/domain/entities/search_result.dart';
part 'search_state.dart';

/// Runs a role's search as the user types and changes what it looks through.
class SearchCubit extends Cubit<SearchState> {
  SearchCubit({
    required this.roleSearchUseCase,
    SearchScope? initialScope,
    Iterable<SearchScope>? only,
    this.debounce = const Duration(milliseconds: 350),
  }) : scopes = _offered(roleSearchUseCase, only),
       super(
         SearchState(
           scope: _offered(roleSearchUseCase, only).contains(initialScope)
               ? initialScope!
               : _offered(roleSearchUseCase, only).first,
         ),
       );

  /// The scopes of the role, narrowed to [only] when a screen looks through
  /// just some of them.
  static List<SearchScope> _offered(
    RoleSearchUseCase useCase,
    Iterable<SearchScope>? only,
  ) {
    final offered = [
      for (final scope in useCase.scopes)
        if (only == null || only.contains(scope)) scope,
    ];
    return offered.isEmpty ? useCase.scopes : offered;
  }

  final RoleSearchUseCase roleSearchUseCase;
  final Duration debounce;
  Timer? _pause;

  /// Only the newest search may fill the page.
  var _request = 0;

  /// In the order they are offered. With one, there is nothing to choose.
  final List<SearchScope> scopes;

  int get minLength => roleSearchUseCase.minLength(state.scope);

  Future<void> start() => _run(state.scope, state.query);

  /// Waits for typing to stop before searching.
  void changeQuery(String query) {
    if (query == state.query) return;
    _pause?.cancel();
    _request++;
    emit(SearchState(scope: state.scope, query: query));
    _pause = Timer(debounce, () => _run(state.scope, query));
  }

  Future<void> changeScope(SearchScope scope) {
    if (scope == state.scope) return Future.value();
    _pause?.cancel();
    return _run(scope, state.query);
  }

  /// Reads the lists again, such as to retry or after a page above this one.
  Future<void> refresh() {
    _pause?.cancel();
    roleSearchUseCase.refresh();
    return _run(state.scope, state.query);
  }

  Future<void> _run(SearchScope scope, String query) async {
    final request = ++_request;
    if (query.trim().length < roleSearchUseCase.minLength(scope)) {
      emit(
        SearchState(scope: scope, query: query, status: SearchStatus.waiting),
      );
      return;
    }
    emit(SearchState(scope: scope, query: query));
    final found = await roleSearchUseCase(scope, query);
    if (isClosed || request != _request) return;
    emit(
      found.fold(
        (failure) => SearchState(
          scope: scope,
          query: query,
          status: SearchStatus.failed,
          failure: failure,
        ),
        (results) => SearchState(
          scope: scope,
          query: query,
          status: SearchStatus.loaded,
          results: results,
        ),
      ),
    );
  }

  @override
  Future<void> close() {
    _pause?.cancel();
    return super.close();
  }
}
