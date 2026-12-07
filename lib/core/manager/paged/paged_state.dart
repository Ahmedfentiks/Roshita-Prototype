part of 'paged_cubit.dart';

class PagedState<T> extends Equatable {
  const PagedState({
    this.items = const [],
    this.hasMore = false,
    this.isLoading = true,
    this.isLoadingMore = false,
    this.failure,
  });

  final List<T> items;
  final bool hasMore;

  /// The first page is on its way.
  final bool isLoading;
  final bool isLoadingMore;

  /// Why the last page could not be read.
  final Failure? failure;

  PagedState<T> copyWith({bool? isLoadingMore}) => PagedState<T>(
    items: items,
    hasMore: hasMore,
    isLoading: isLoading,
    isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    failure: failure,
  );

  @override
  List<Object?> get props => [
    items,
    hasMore,
    isLoading,
    isLoadingMore,
    failure,
  ];
}
