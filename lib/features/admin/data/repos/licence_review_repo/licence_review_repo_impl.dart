import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/core/errors/guard.dart';
import 'package:roshita/features/admin/data/datasource/remote/admin_remote.dart';
import 'package:roshita/features/admin/domain/entities/licence_applicant.dart';
import 'package:roshita/features/admin/domain/repos/licence_review_repo/licence_review_repo.dart';
import 'package:roshita/features/authentication/domain/entities/professional_profile.dart';

class LicenceReviewRepoImpl implements LicenceReviewRepo {
  const LicenceReviewRepoImpl({required this.adminRemote});

  final AdminRemote adminRemote;

  @override
  Future<Either<Failure, List<LicenceApplicant>>> getApplicants() =>
      guard(adminRemote.fetchAll);

  @override
  Future<Either<Failure, LicenceApplicant>> getApplicant(String applicantId) =>
      guard(() => adminRemote.fetchApplicant(applicantId));

  @override
  Future<Either<Failure, Unit>> saveReview(
    String applicantId,
    LicenceStatus status,
    String note,
  ) => guard(() async {
    switch (status) {
      case LicenceStatus.approved:
        await adminRemote.approve(applicantId);
      case LicenceStatus.rejected:
        await adminRemote.reject(applicantId, note);
      case LicenceStatus.emailPending ||
          LicenceStatus.underReview ||
          LicenceStatus.needsNewPhoto:
        throw UnsupportedError('The server cannot record $status');
    }
    return unit;
  });
}
