import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/admin/domain/entities/erasure_request.dart';

abstract class ErasureRepo {
  /// The requests waiting for an administrator.
  Future<Either<Failure, List<ErasureRequest>>> getRequests();

  /// Erases the personal details for good.
  Future<Either<Failure, Unit>> erase(
    String prescriptionId,
    ErasureReason reason,
  );
}
