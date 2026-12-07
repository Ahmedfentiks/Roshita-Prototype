import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/manager/load/load_cubit.dart';
import 'package:roshita/core/utils/role_routes/admin_routes.dart';
import 'package:roshita/core/manager/action/action_cubit.dart';
import 'package:roshita/core/manager/submission/submission_cubit.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/theme/status_colors.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/app_text_field.dart';
import 'package:roshita/core/widgets/error_banner.dart';
import 'package:roshita/core/widgets/footer_scroll_view.dart';
import 'package:roshita/core/widgets/primary_button.dart';
import 'package:roshita/core/widgets/status_banner.dart';
import 'package:roshita/features/admin/domain/entities/licence_applicant.dart';
import 'package:roshita/features/admin/domain/usecases/review_applicant_use_case.dart';
import 'package:roshita/features/admin/presentation/views/helpers/admin_labels.dart';
import 'package:roshita/features/admin/presentation/views/widgets/admin_header.dart';
import 'package:roshita/features/admin/presentation/views/widgets/licence_card_preview.dart';
import 'package:roshita/features/admin/presentation/views/widgets/licence_check_rows.dart';
import 'package:roshita/features/admin/presentation/views/widgets/person_header_card.dart';
import 'package:roshita/features/authentication/domain/entities/licence_checks.dart';

/// The content of [ApplicantReviewView], once the record is there.
class ApplicantReviewViewBody extends StatefulWidget {
  const ApplicantReviewViewBody({
    super.key,
    required this.applicant,
    required this.review,
  });

  final LicenceApplicant applicant;
  final ReviewApplicantUseCase review;

  @override
  State<ApplicantReviewViewBody> createState() =>
      _ApplicantReviewViewBodyState();
}

class _ApplicantReviewViewBodyState extends State<ApplicantReviewViewBody> {
  final _note = TextEditingController();
  bool _checksConfirmed = false;
  LicenceDecision? _sent;

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  void _decide(LicenceDecision decision) {
    _sent = decision;
    context.read<ActionCubit>().submit(
      () => widget.review(
        applicantId: widget.applicant.id,
        decision: decision,
        note: _note.text,
        checksConfirmed: _checksConfirmed,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final applicant = widget.applicant;
    final actions = context.watch<ActionCubit>().state;
    final isBusy = actions is SubmissionLoading;
    final allPassed = applicant.checks.allPassedAt(DateTime.now());
    final danger = context.statusColors(StatusTone.critical);

    return BlocListener<ActionCubit, SubmissionState>(
      listener: (context, state) {
        if (state is! SubmissionSuccess) return;
        context.showMessage(switch (_sent!) {
          LicenceDecision.approve => l10n.accountApproved,
          LicenceDecision.reject => l10n.applicationRejected,
          LicenceDecision.askForPhoto => l10n.photoRequested,
        });
        context.popOrGo(AdminRoutes.homePath);
      },
      child: FooterScrollView(
        onRefresh: context.read<LoadCubit<LicenceApplicant>>().load,
        footer: [
          if (actions case SubmissionFailure(:final failure))
            ErrorBanner(message: l10n.adminMessage(failure)),
          if (applicant.isWaiting) ...[
            // The server keeps no licence card, so there is no clearer photo
            // to ask for.
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: OutlinedButton(
                    onPressed: isBusy
                        ? null
                        : () => _decide(LicenceDecision.reject),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(PrimaryButton.height),
                      foregroundColor: danger.foreground,
                      side: BorderSide(color: danger.solid),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: Text(
                      l10n.rejectApplication,
                      textAlign: TextAlign.center,
                      style: Styles.button,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 3,
                  child: PrimaryButton(
                    label: l10n.approveAccount,
                    isLoading: isBusy && _sent == LicenceDecision.approve,
                    onPressed: !isBusy && (allPassed || _checksConfirmed)
                        ? () => _decide(LicenceDecision.approve)
                        : null,
                  ),
                ),
              ],
            ),
          ],
        ],
        children: [
          AdminHeader(title: l10n.reviewApplicant),
          PersonHeaderCard(
            name: applicant.fullName,
            role: l10n.roleName(applicant.role),
            lines: [
              if (l10n.applicantWorkplace(applicant).isNotEmpty)
                l10n.applicantWorkplace(applicant),
              '\u2066${applicant.email}\u2069 · '
                  '${l10n.timeAgo(applicant.profile.submittedAt, DateTime.now())}',
            ],
          ),
          const SizedBox(height: 8),
          if (applicant.bio.isNotEmpty) ...[
            StatusBanner(
              tone: StatusTone.minor,
              title: l10n.aboutApplicant,
              message: applicant.bio,
            ),
            const SizedBox(height: 8),
          ],
          if (applicant.application.licenceCardName.isNotEmpty) ...[
            LicenceCardPreview(fileName: applicant.application.licenceCardName),
            const SizedBox(height: 8),
          ],
          LicenceCheckRows(applicant: applicant),
          const SizedBox(height: 8),
          if (applicant.isWaiting) ..._form(allPassed) else _outcome(),
        ],
      ),
    );
  }

  List<Widget> _form(bool allPassed) {
    final l10n = context.l10n;
    final actions = context.read<ActionCubit>();
    return [
      if (!allPassed) ...[
        StatusBanner(
          tone: StatusTone.moderate,
          message: widget.applicant.checks == const LicenceChecks()
              ? l10n.nothingCheckedWarning
              : l10n.checksNotPassedWarning,
        ),
        CheckboxListTile(
          value: _checksConfirmed,
          controlAffinity: ListTileControlAffinity.leading,
          contentPadding: EdgeInsets.zero,
          title: Text(
            l10n.confirmCheckedMyself,
            style: Styles.smallParagraphSemiBold.copyWith(
              color: context.colors.textPrimary,
            ),
          ),
          onChanged: (value) {
            setState(() => _checksConfirmed = value ?? false);
            actions.reset();
          },
        ),
        const SizedBox(height: 4),
      ],
      AppTextField(
        label: l10n.noteToApplicant,
        hint: l10n.noteToApplicantHint,
        controller: _note,
        maxLines: 2,
        maxLength: ReviewApplicantUseCase.maxNoteLength,
        variant: AppTextFieldVariant.outlined,
        onChanged: (_) => actions.reset(),
      ),
    ];
  }

  /// What was decided, once there is nothing left to decide.
  Widget _outcome() {
    final l10n = context.l10n;
    final profile = widget.applicant.profile;
    final (label: title, :tone) = l10n.statusFlag(widget.applicant);
    final reviewedAt = profile.reviewedAt;
    return StatusBanner(
      tone: tone,
      title: title,
      message: [
        if (profile.reviewNote.isNotEmpty) profile.reviewNote,
        if (reviewedAt != null) context.formatMoment(reviewedAt),
        if (profile.reviewNote.isEmpty && reviewedAt == null) l10n.noReviewNote,
      ].join('\n'),
    );
  }
}
