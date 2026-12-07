part of 'submission_cubit.dart';

/// State of a one-shot form submission, shared by the form cubits.
sealed class SubmissionState extends Equatable {
  const SubmissionState();

  @override
  List<Object?> get props => [];
}

final class SubmissionInitial extends SubmissionState {
  const SubmissionInitial();
}

final class SubmissionLoading extends SubmissionState {
  const SubmissionLoading();
}

final class SubmissionSuccess extends SubmissionState {
  const SubmissionSuccess();
}

final class SubmissionFailure extends SubmissionState {
  const SubmissionFailure(this.failure);

  final Failure failure;

  @override
  List<Object?> get props => [failure];
}
