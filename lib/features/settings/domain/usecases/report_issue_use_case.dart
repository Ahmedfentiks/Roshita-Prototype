import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/settings/domain/entities/support_requests.dart';
import 'package:roshita/features/settings/domain/repos/support_repo/support_repo.dart';

class ReportIssueUseCase {
  const ReportIssueUseCase({required this.supportRepo});

  final SupportRepo supportRepo;

  Future<Either<Failure, Unit>> call({
    required IssueCategory? category,
    required String description,
  }) async {
    if (category == null || description.trim().isEmpty) {
      return left(SupportFailure(SupportError.requiredFields));
    }
    return supportRepo.reportIssue(
      IssueReport(category: category, description: description.trim()),
    );
  }
}
