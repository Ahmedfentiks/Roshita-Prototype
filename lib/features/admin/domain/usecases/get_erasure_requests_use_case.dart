import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/admin/domain/entities/admin_failure.dart';
import 'package:roshita/features/admin/domain/entities/erasure_request.dart';
import 'package:roshita/features/admin/domain/repos/erasure_repo/erasure_repo.dart';
import 'package:roshita/features/authentication/domain/repos/auth_repo.dart';

Either<Failure, T> refusedErasure<T>(AdminError error) =>
    left(AdminFailure(error));

/// The erasure requests an administrator may see, the one waiting longest
/// first.
class GetErasureRequestsUseCase {
  const GetErasureRequestsUseCase({
    required this.authRepo,
    required this.erasureRepo,
  });

  final AuthRepo authRepo;
  final ErasureRepo erasureRepo;

  Future<Either<Failure, List<ErasureRequest>>> call() async {
    if (!(authRepo.currentUser?.isAdmin ?? false)) {
      return refusedErasure(AdminError.notAdmin);
    }
    final all = await erasureRepo.getRequests();
    DateTime since(ErasureRequest request) =>
        request.requestedAt ?? request.eraseAfter;
    return all.map(
      (requests) => [...requests]..sort((a, b) => since(a).compareTo(since(b))),
    );
  }
}
