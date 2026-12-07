import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/core/utils/network/api_exception.dart';

/// Runs a data-layer [action] and converts thrown errors into a [Failure].
///
/// [onError] may claim an error first. An [ApiException] it leaves becomes a
/// [ServerFailure].
Future<Either<Failure, T>> guard<T>(
  Future<T> Function() action, {
  Failure? Function(Object error)? onError,
}) async {
  try {
    return right(await action());
  } catch (error) {
    final claimed = onError?.call(error);
    if (claimed != null) return left(claimed);
    if (error is ApiException) return left(ServerFailure.from(error));
    return left(UnexpectedFailure(error.toString()));
  }
}
