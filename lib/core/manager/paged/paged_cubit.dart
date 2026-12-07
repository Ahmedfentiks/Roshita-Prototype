import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/errors/failures.dart';
part 'paged_state.dart';

/// A list the server sends a page at a time, narrowed by a filter. Changing the
/// filter starts again from the first page.
class PagedCubit<T, F> extends Cubit<PagedState<T>> {
  PagedCubit({required this.loader, required F filter})
    : _filter = filter,
      super(const PagedState());

  /// One page of what [filter] allows. The first page is number 1.
  final Future<Either<Failure, ({List<T> items, bool hasMore})>> Function(
    F filter,
    int page,
  )
  loader;

  F _filter;
  var _page = 0;

  F get filter => _filter;

  /// Starts again from the first page. What is shown stays until the answer.
  Future<void> load() => _read(1);

  Future<void> refilter(F filter) {
    _filter = filter;
    // The list under another filter is not this one's.
    emit(const PagedState());
    return _read(1);
  }

  Future<void> loadMore() async {
    if (!state.hasMore || state.isLoadingMore || state.isLoading) return;
    await _read(_page + 1);
  }

  Future<void> _read(int page) async {
    final filter = _filter;
    if (page > 1) emit(state.copyWith(isLoadingMore: true));
    final result = await loader(filter, page);
    // Another filter was chosen while this answer was on its way.
    if (isClosed || filter != _filter) return;
    emit(
      result.fold(
        (failure) => PagedState<T>(
          items: page > 1 ? state.items : const [],
          isLoading: false,
          failure: failure,
        ),
        (loaded) {
          _page = page;
          return PagedState<T>(
            items: [if (page > 1) ...state.items, ...loaded.items],
            hasMore: loaded.hasMore,
            isLoading: false,
          );
        },
      ),
    );
  }
}
