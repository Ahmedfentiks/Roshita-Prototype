import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/core/manager/submission/submission_cubit.dart';

/// Runs one step a screen takes, such as a decision. Repeated taps are ignored
/// while it runs.
class ActionCubit extends SubmissionCubit {
  Future<void> submit(Future<Either<Failure, Unit>> Function() step) =>
      run(step);
}
