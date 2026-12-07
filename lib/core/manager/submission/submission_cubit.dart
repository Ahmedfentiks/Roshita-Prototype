import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:equatable/equatable.dart';
part 'submission_state.dart';

abstract class SubmissionCubit extends Cubit<SubmissionState> {
  SubmissionCubit() : super(const SubmissionInitial());

  /// Runs [action] once, ignoring repeated taps while it is in flight.
  Future<void> run<T>(
    Future<Either<Failure, T>> Function() action, {
    void Function(T value)? onSuccess,
  }) async {
    if (state is SubmissionLoading) return;
    emit(const SubmissionLoading());
    final result = await action();
    if (isClosed) return;
    result.fold((failure) => emit(SubmissionFailure(failure)), (value) {
      onSuccess?.call(value);
      emit(const SubmissionSuccess());
    });
  }

  /// Refuses a form before there is anything to run.
  void fail(Failure failure) {
    if (state is! SubmissionLoading) emit(SubmissionFailure(failure));
  }

  /// Clears a previous result, e.g. when the user edits the form again.
  void reset() {
    if (state is! SubmissionLoading) emit(const SubmissionInitial());
  }
}
