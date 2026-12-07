import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/admin/domain/entities/licence_applicant.dart';
import 'package:roshita/features/authentication/domain/entities/professional_profile.dart';

abstract class LicenceReviewRepo {
  /// Every doctor and pharmacist that can be found, whatever their status.
  Future<Either<Failure, List<LicenceApplicant>>> getApplicants();

  /// One application as it stands now, decided or not.
  Future<Either<Failure, LicenceApplicant>> getApplicant(String applicantId);

  Future<Either<Failure, Unit>> saveReview(
    String applicantId,
    LicenceStatus status,
    String note,
  );
}
