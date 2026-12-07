import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/errors/failures.dart';
part 'load_state.dart';

class LoadCubit<T> extends Cubit<LoadState<T>> {
  LoadCubit({required this.loader}) : super(LoadInProgress<T>());

  final Future<Either<Failure, T>> Function() loader;

  Future<void> load() async {
    // A retry shows that it is working. A refresh keeps what is on screen.
    if (state is LoadFailure<T>) emit(LoadInProgress<T>());
    final result = await loader();
    if (isClosed) return;
    emit(result.fold(LoadFailure<T>.new, LoadSuccess<T>.new));
  }

  /// Runs a change to the loaded data, then reads it again. Returns whether
  /// the change succeeded.
  Future<bool> perform(Future<Either<Failure, Unit>> Function() change) async {
    final result = await change();
    if (!isClosed) await load();
    return result.isRight();
  }
}
