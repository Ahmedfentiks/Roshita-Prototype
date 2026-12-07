import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/core/errors/guard.dart';
import 'package:roshita/features/admin/data/datasource/remote/admin_remote.dart';
import 'package:roshita/features/admin/domain/entities/erasure_request.dart';
import 'package:roshita/features/admin/domain/repos/erasure_repo/erasure_repo.dart';

class ErasureRepoImpl implements ErasureRepo {
  const ErasureRepoImpl({required this.adminRemote});

  final AdminRemote adminRemote;

  @override
  Future<Either<Failure, List<ErasureRequest>>> getRequests() =>
      guard(adminRemote.fetchErasureRequests);

  @override
  Future<Either<Failure, Unit>> erase(
    String prescriptionId,
    ErasureReason reason,
  ) => guard(() async {
    await adminRemote.erase(prescriptionId, reason);
    return unit;
  });
}
