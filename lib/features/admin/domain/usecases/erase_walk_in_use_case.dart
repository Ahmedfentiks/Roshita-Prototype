import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/admin/domain/entities/admin_failure.dart';
import 'package:roshita/features/admin/domain/entities/erasure_request.dart';
import 'package:roshita/features/admin/domain/repos/erasure_repo/erasure_repo.dart';
import 'package:roshita/features/admin/domain/usecases/get_erasure_requests_use_case.dart';
import 'package:roshita/features/admin/domain/usecases/get_erasure_request_use_case.dart';

/// Erasing cannot be undone, so it takes a reason and the administrator's own
/// confirmation.
class EraseWalkInUseCase {
  const EraseWalkInUseCase({
    required this.getErasureRequestUseCase,
    required this.erasureRepo,
  });

  final GetErasureRequestUseCase getErasureRequestUseCase;
  final ErasureRepo erasureRepo;

  Future<Either<Failure, Unit>> call({
    required String prescriptionId,
    required ErasureReason? reason,
    required bool confirmed,
  }) async {
    final found = await getErasureRequestUseCase(prescriptionId);
    return found.fold((failure) async => left(failure), (request) async {
      if (request.isErased) return refusedErasure(AdminError.alreadyErased);
      if (reason == null) return refusedErasure(AdminError.noErasureReason);
      if (!confirmed) return refusedErasure(AdminError.erasureNotConfirmed);
      return erasureRepo.erase(request.prescriptionId, reason);
    });
  }
}
