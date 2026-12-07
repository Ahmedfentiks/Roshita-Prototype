import 'package:roshita/core/manager/submission/submission_cubit.dart';
import 'package:roshita/features/settings/domain/entities/support_requests.dart';
import 'package:roshita/features/settings/domain/usecases/report_issue_use_case.dart';

class ReportIssueCubit extends SubmissionCubit {
  ReportIssueCubit({required this.reportIssueUseCase});

  final ReportIssueUseCase reportIssueUseCase;

  Future<void> report({
    required IssueCategory? category,
    required String description,
  }) => run(
    () => reportIssueUseCase(category: category, description: description),
  );
}
