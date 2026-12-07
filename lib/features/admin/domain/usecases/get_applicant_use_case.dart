import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/admin/domain/entities/admin_failure.dart';
import 'package:roshita/features/admin/domain/entities/licence_applicant.dart';
import 'package:roshita/features/admin/domain/repos/licence_review_repo/licence_review_repo.dart';
import 'package:roshita/features/authentication/domain/repos/auth_repo.dart';
import 'package:roshita/features/admin/domain/usecases/get_applicants_use_case.dart';

/// Reads one application afresh, with all the server knows about it.
class GetApplicantUseCase {
  const GetApplicantUseCase({
    required this.authRepo,
    required this.licenceReviewRepo,
  });

  final AuthRepo authRepo;
  final LicenceReviewRepo licenceReviewRepo;

  Future<Either<Failure, LicenceApplicant>> call(String id) async {
    if (!(authRepo.currentUser?.isAdmin ?? false)) {
      return refusedReview(AdminError.notAdmin);
    }
    return licenceReviewRepo.getApplicant(id);
  }
}
