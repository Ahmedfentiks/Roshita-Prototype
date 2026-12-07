import 'package:flutter/material.dart';
import 'package:roshita/core/widgets/section_heading.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/core/manager/submission/submission_cubit.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/app_text_field.dart';
import 'package:roshita/core/widgets/error_banner.dart';
import 'package:roshita/core/widgets/primary_button.dart';
import 'package:roshita/core/widgets/screen_header.dart';
import 'package:roshita/core/widgets/scrollable_content.dart';
import 'package:roshita/features/settings/domain/entities/support_requests.dart';
import 'package:roshita/features/settings/presentation/manager/report_issue/report_issue_cubit.dart';
import 'package:roshita/features/settings/presentation/views/helpers/support_error_messages.dart';
import 'package:roshita/features/settings/presentation/views/widgets/issue_category_picker.dart';
import 'package:roshita/features/settings/presentation/views/helpers/show_success_dialog.dart';

/// The content of [ReportIssueView].
class ReportIssueViewBody extends StatefulWidget {
  const ReportIssueViewBody({super.key});

  @override
  State<ReportIssueViewBody> createState() => _ReportIssueViewBodyState();
}

class _ReportIssueViewBodyState extends State<ReportIssueViewBody> {
  final _description = TextEditingController();
  IssueCategory? _category;

  @override
  void dispose() {
    _description.dispose();
    super.dispose();
  }

  void _submit() => context.read<ReportIssueCubit>().report(
    category: _category,
    description: _description.text,
  );

  void _clearResult() => context.read<ReportIssueCubit>().reset();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocConsumer<ReportIssueCubit, SubmissionState>(
      listener: (context, state) {
        if (state is SubmissionSuccess) {
          _description.clear();
          setState(() => _category = null);
          showSuccessDialog(
            context,
            title: l10n.reportSubmittedTitle,
            message: l10n.reportSubmittedBody,
          );
        }
      },
      builder: (context, state) => ScrollableContent(
        children: [
          ScreenHeader(
            title: l10n.reportIssueTitle,
            subtitle: l10n.reportIssueSubtitle,
            onBack: () => context.popOrGo(AppRouter.homePath),
          ),
          const SizedBox(height: 4),
          SectionHeading(
            l10n.issueCategory,
            bottom: 10,
            primary: true,
            style: Styles.subtitleSemiBold,
          ),
          IssueCategoryPicker(
            selected: _category,
            onSelected: (category) {
              setState(() => _category = category);
              _clearResult();
            },
          ),
          SectionHeading(
            l10n.describeIssue,
            bottom: 10,
            primary: true,
            style: Styles.subtitleSemiBold,
          ),
          AppTextField(
            hint: l10n.describeIssueHint,
            controller: _description,
            maxLines: 4,
            variant: AppTextFieldVariant.outlined,
            onChanged: (_) => _clearResult(),
          ),
          const SizedBox(height: 18),
          if (state is SubmissionFailure) ...[
            ErrorBanner(message: l10n.supportFailureMessage(state.failure)),
            const SizedBox(height: 10),
          ],
          PrimaryButton(
            label: l10n.reportIssueButton,
            isLoading: state is SubmissionLoading,
            onPressed: _submit,
          ),
        ],
      ),
    );
  }
}
