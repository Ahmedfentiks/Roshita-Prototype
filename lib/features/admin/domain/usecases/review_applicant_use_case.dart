import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/admin/domain/entities/admin_failure.dart';
import 'package:roshita/features/admin/domain/entities/licence_applicant.dart';
import 'package:roshita/features/admin/domain/repos/licence_review_repo/licence_review_repo.dart';
import 'package:roshita/features/admin/domain/usecases/get_applicants_use_case.dart';
import 'package:roshita/features/admin/domain/usecases/get_applicant_use_case.dart';

/// Decides a waiting application. Approving opens clinical tools and patient
/// data, so it takes the administrator's own confirmation unless every check
/// passed.
class ReviewApplicantUseCase {
  const ReviewApplicantUseCase({
    required this.getApplicantUseCase,
    required this.licenceReviewRepo,
  });

  static const maxNoteLength = 500;

  final GetApplicantUseCase getApplicantUseCase;
  final LicenceReviewRepo licenceReviewRepo;

  Future<Either<Failure, Unit>> call({
    required String applicantId,
    required LicenceDecision decision,
    String note = '',
    bool checksConfirmed = false,
  }) async {
    final found = await getApplicantUseCase(applicantId);
    return found.fold((failure) async => left(failure), (applicant) async {
      final error = _validate(applicant, decision, note, checksConfirmed);
      if (error != null) return refusedReview(error);
      return licenceReviewRepo.saveReview(
        applicant.id,
        decision.outcome,
        note.trim(),
      );
    });
  }

  AdminError? _validate(
    LicenceApplicant applicant,
    LicenceDecision decision,
    String note,
    bool checksConfirmed,
  ) {
    if (!applicant.isWaiting) return AdminError.notWaiting;
    if (note.length > maxNoteLength) return AdminError.noteTooLong;
    if (decision != LicenceDecision.approve) {
      // The applicant has to be told what to put right.
      return note.trim().isEmpty ? AdminError.noteRequired : null;
    }
    return applicant.checks.allPassedAt(DateTime.now()) || checksConfirmed
        ? null
        : AdminError.checksNotConfirmed;
  }
}
