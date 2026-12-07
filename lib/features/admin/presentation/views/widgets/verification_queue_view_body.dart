import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:roshita/core/utils/role_routes/admin_routes.dart';
import 'package:roshita/core/manager/load/load_cubit.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/theme/status_colors.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/widgets/app_text_field.dart';
import 'package:roshita/core/widgets/large_header.dart';
import 'package:roshita/core/widgets/load_state_view.dart';
import 'package:roshita/core/widgets/scrollable_content.dart';
import 'package:roshita/core/widgets/search_field.dart';
import 'package:roshita/core/widgets/segmented_control.dart';
import 'package:roshita/features/admin/domain/entities/licence_applicant.dart';
import 'package:roshita/features/admin/presentation/views/helpers/admin_labels.dart';
import 'package:roshita/features/admin/presentation/views/widgets/empty_list_note.dart';
import 'package:roshita/features/admin/presentation/views/widgets/person_card.dart';
import 'package:roshita/features/admin/presentation/views/widgets/review_stats.dart';
import 'package:roshita/features/authentication/domain/entities/professional_profile.dart';

/// The content of [VerificationQueueView].
class VerificationQueueViewBody extends StatefulWidget {
  const VerificationQueueViewBody({super.key});

  @override
  State<VerificationQueueViewBody> createState() =>
      _VerificationQueueViewBodyState();
}

class _VerificationQueueViewBodyState extends State<VerificationQueueViewBody> {
  final _search = TextEditingController();
  var _status = _StatusFilter.all;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  /// By name or licence ID.
  bool _matches(LicenceApplicant applicant) {
    final query = _search.text.trim().toLowerCase();
    return applicant.fullName.toLowerCase().contains(query) ||
        applicant.application.licenceId.toLowerCase().contains(query);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return RefreshIndicator(
      onRefresh: context.read<LoadCubit<List<LicenceApplicant>>>().load,
      child: ScrollableContent(
        alwaysScrollable: true,
        children: [
          const SizedBox(height: 8),
          LargeHeader(
            title: l10n.verification,
            subtitle: l10n.verificationSubtitle,
            trailing: IconButton(
              tooltip: l10n.showPendingApplications,
              onPressed: () => setState(() {
                _status = _StatusFilter.pending;
                _search.clear();
                context.read<LoadCubit<List<LicenceApplicant>>>().load();
              }),
              icon: Icon(
                Icons.notifications_none,
                color: context.colors.textPrimary,
              ),
              style: IconButton.styleFrom(
                backgroundColor: context.colors.surface,
              ),
            ),
          ),
          const SizedBox(height: 16),
          LoadStateView<List<LicenceApplicant>>(builder: _buildQueue),
        ],
      ),
    );
  }

  Widget _buildQueue(BuildContext context, List<LicenceApplicant> applicants) {
    final l10n = context.l10n;
    final now = DateTime.now();
    int count(_StatusFilter filter) => applicants.where(filter.includes).length;
    final listed = applicants.where(_status.includes).toList();
    final visible = listed.where(_matches).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ReviewStats(
          stats: [
            (
              count: count(_StatusFilter.pending),
              label: l10n.statusPending,
              tone: StatusTone.moderate,
            ),
            (
              count: count(_StatusFilter.verified),
              label: l10n.verified,
              tone: StatusTone.safe,
            ),
            (
              count: count(_StatusFilter.rejected),
              label: l10n.statusRejected,
              tone: StatusTone.critical,
            ),
          ],
        ),
        const SizedBox(height: 16),
        SegmentedControl<_StatusFilter>(
          segments: {
            _StatusFilter.all: l10n.filterAllRoles,
            _StatusFilter.pending: l10n.statusPending,
            _StatusFilter.verified: l10n.verified,
            _StatusFilter.rejected: l10n.statusRejected,
          },
          selected: _status,
          onSelected: (status) => setState(() => _status = status),
          sizeToLabels: true,
        ),
        const SizedBox(height: 12),
        SearchField(
          hint: l10n.searchNameOrLicence,
          controller: _search,
          variant: AppTextFieldVariant.pill,
          onChanged: (_) => setState(() {}),
        ),
        const SizedBox(height: 12),
        if (visible.isEmpty)
          EmptyListNote(
            text: listed.isEmpty
                ? l10n.noApplications
                : l10n.noMatchingApplication,
          ),
        for (final applicant in visible)
          Padding(
            key: ValueKey(applicant.id),
            padding: const EdgeInsets.only(bottom: 12),
            child: PersonCard(
              name: applicant.fullName,
              role: l10n.roleName(applicant.role),
              detail: l10n.applicantQueueLine(applicant, now),
              flag: l10n.statusFlag(applicant),
              onTap: () =>
                  context.push(AdminRoutes.applicantPath(applicant.id)),
            ),
          ),
      ],
    );
  }
}

enum _StatusFilter {
  all,
  pending,
  verified,
  rejected;

  bool includes(LicenceApplicant applicant) {
    bool has(LicenceStatus status) =>
        applicant.isStatusKnown && applicant.status == status;
    return switch (this) {
      _StatusFilter.all => true,
      _StatusFilter.pending => applicant.isWaiting,
      _StatusFilter.verified => has(LicenceStatus.approved),
      _StatusFilter.rejected => has(LicenceStatus.rejected),
    };
  }
}
