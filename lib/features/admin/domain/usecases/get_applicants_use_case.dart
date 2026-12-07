import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/admin/domain/entities/admin_failure.dart';
import 'package:roshita/features/admin/domain/entities/licence_applicant.dart';
import 'package:roshita/features/admin/domain/repos/licence_review_repo/licence_review_repo.dart';
import 'package:roshita/features/authentication/domain/entities/professional_profile.dart';
import 'package:roshita/features/authentication/domain/repos/auth_repo.dart';

Either<Failure, T> refusedReview<T>(AdminError error) =>
    left(AdminFailure(error));

/// The applications an administrator may see, newest first. An unverified email
/// is not up for review yet.
class GetApplicantsUseCase {
  const GetApplicantsUseCase({
    required this.authRepo,
    required this.licenceReviewRepo,
  });

  final AuthRepo authRepo;
  final LicenceReviewRepo licenceReviewRepo;

  Future<Either<Failure, List<LicenceApplicant>>> call() async {
    if (!(authRepo.currentUser?.isAdmin ?? false)) {
      return refusedReview(AdminError.notAdmin);
    }
    final all = await licenceReviewRepo.getApplicants();
    return all.map(
      (applicants) => [
        for (final applicant in applicants)
          if (applicant.status != LicenceStatus.emailPending) applicant,
      ]..sort((a, b) => b.profile.submittedAt.compareTo(a.profile.submittedAt)),
    );
  }
}
