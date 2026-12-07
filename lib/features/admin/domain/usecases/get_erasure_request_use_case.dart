import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/admin/domain/entities/admin_failure.dart';
import 'package:roshita/features/admin/domain/entities/erasure_request.dart';
import 'package:roshita/features/admin/domain/usecases/get_erasure_requests_use_case.dart';

/// The server has no address for one request, so it is found in the list.
class GetErasureRequestUseCase {
  const GetErasureRequestUseCase({required this.getErasureRequestsUseCase});

  final GetErasureRequestsUseCase getErasureRequestsUseCase;

  Future<Either<Failure, ErasureRequest>> call(String prescriptionId) async {
    final all = await getErasureRequestsUseCase();
    return all.flatMap((requests) {
      for (final request in requests) {
        if (request.prescriptionId == prescriptionId) return right(request);
      }
      return refusedErasure(AdminError.unknownRequest);
    });
  }
}
