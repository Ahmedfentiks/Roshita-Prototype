part of 'load_cubit.dart';

/// State of a screen that loads a single piece of data.
sealed class LoadState<T> extends Equatable {
  const LoadState();

  @override
  List<Object?> get props => [];
}

final class LoadInProgress<T> extends LoadState<T> {
  const LoadInProgress();
}

final class LoadSuccess<T> extends LoadState<T> {
  const LoadSuccess(this.data);

  final T data;

  @override
  List<Object?> get props => [data];
}

final class LoadFailure<T> extends LoadState<T> {
  const LoadFailure(this.failure);

  final Failure failure;

  @override
  List<Object?> get props => [failure];
}
