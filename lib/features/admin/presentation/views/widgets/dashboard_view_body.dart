import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/manager/load/load_cubit.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/theme/status_colors.dart';
import 'package:roshita/core/widgets/app_card.dart';
import 'package:roshita/core/widgets/app_icon.dart';
import 'package:roshita/core/widgets/icon_badge.dart';
import 'package:roshita/core/widgets/info_note.dart';
import 'package:roshita/core/widgets/large_header.dart';
import 'package:roshita/core/widgets/load_state_view.dart';
import 'package:roshita/core/widgets/record_card.dart';
import 'package:roshita/core/widgets/scrollable_content.dart';
import 'package:roshita/core/widgets/secondary_button.dart';
import 'package:roshita/core/widgets/status_chip.dart';
import 'package:roshita/features/admin/domain/entities/admin_dashboard.dart';
import 'package:roshita/features/admin/presentation/views/helpers/admin_labels.dart';
import 'package:roshita/features/admin/presentation/views/widgets/audit_tile.dart';
import 'package:roshita/features/admin/presentation/views/widgets/bar_chart_card.dart';
import 'package:roshita/features/admin/presentation/views/widgets/empty_list_note.dart';
import 'package:roshita/features/admin/presentation/views/widgets/review_stats.dart';

/// The content of [DashboardView].
class DashboardViewBody extends StatelessWidget {
  const DashboardViewBody({super.key, required this.onShowVerification});

  /// How many recent actions the first page lists.
  static const _recentShown = 5;

  final VoidCallback onShowVerification;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return RefreshIndicator(
      onRefresh: context.read<LoadCubit<AdminDashboard>>().load,
      child: ScrollableContent(
        alwaysScrollable: true,
        children: [
          const SizedBox(height: 8),
          LargeHeader(
            title: l10n.dashboardTitle,
            subtitle: l10n.dashboardSubtitle,
          ),
          const SizedBox(height: 16),
          LoadStateView<AdminDashboard>(builder: _buildDashboard),
        ],
      ),
    );
  }

  Widget _buildDashboard(BuildContext context, AdminDashboard dashboard) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ReviewStats(
          stats: [
            (
              count: dashboard.totalUsers,
              label: l10n.dashUsers,
              tone: StatusTone.minor,
            ),
            (
              count: dashboard.activeUsers,
              label: l10n.dashActiveUsers,
              tone: StatusTone.safe,
            ),
            (
              count: dashboard.pendingVerifications,
              label: l10n.dashWaitingReview,
              tone: StatusTone.moderate,
            ),
          ],
        ),
        const SizedBox(height: 12),
        ReviewStats(
          stats: [
            (
              count: dashboard.totalPatients,
              label: l10n.dashPatients,
              tone: StatusTone.minor,
            ),
            (
              count: dashboard.totalPharmacists,
              label: l10n.dashPharmacists,
              tone: StatusTone.minor,
            ),
          ],
        ),
        if (dashboard.pendingVerifications > 0) ...[
          const SizedBox(height: 12),
          RecordCard(
            leading: const IconBadge(
              icon: AppIconData(Icons.verified_user_outlined),
              size: 44,
              iconSize: 22,
            ),
            title: l10n.dashWaitingReview,
            lines: [
              '${l10n.dashPharmacists}: ${dashboard.pendingPharmacists}',
            ],
            onTap: onShowVerification,
          ),
        ],
        const SizedBox(height: 12),
        _Counts(
          title: l10n.dashPrescriptions,
          total: dashboard.totalPrescriptions,
          counts: dashboard.prescriptionsByStatus,
        ),
        const SizedBox(height: 12),
        _Counts(
          title: l10n.dashSuggestions,
          counts: dashboard.suggestionsByStatus,
        ),
        const SizedBox(height: 12),
        _ChartsSection(dashboard: dashboard),
        const SizedBox(height: 20),
        _SectionTitle(l10n.recentAdminActions),
        if (dashboard.recentActivities.isEmpty)
          EmptyListNote(text: l10n.noAdminActions),
        for (final entry in dashboard.recentActivities.take(_recentShown))
          Padding(
            key: ValueKey(entry.id),
            padding: const EdgeInsets.only(bottom: 12),
            child: AuditTile(entry: entry),
          ),
        if (dashboard.limitations.isNotEmpty) ...[
          const SizedBox(height: 8),
          _SectionTitle(l10n.dashLimitations),
          for (final text in dashboard.limitations)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: InfoNote(text: text),
            ),
        ],
      ],
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        text,
        style: Styles.paragraphMedium.copyWith(
          color: context.colors.textPrimary,
        ),
      ),
    );
  }
}

/// A figure for each status of one kind of record.
class _Counts extends StatelessWidget {
  const _Counts({required this.title, required this.counts, this.total});

  final String title;
  final int? total;
  final Map<String, int> counts;

  static StatusTone _tone(String status) => switch (status.toLowerCase()) {
    'active' || 'approved' => StatusTone.safe,
    'cancelled' || 'rejected' => StatusTone.critical,
    'pending' => StatusTone.moderate,
    _ => StatusTone.missing,
  };

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: Styles.smallParagraphSemiBold.copyWith(
                    color: colors.textPrimary,
                  ),
                ),
              ),
              if (total case final total?)
                Text(
                  '$total',
                  style: Styles.titleSemiBold.copyWith(color: colors.accent),
                ),
            ],
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final MapEntry(:key, :value) in counts.entries)
                StatusChip(
                  label: '${l10n.recordStatusName(key)} · $value',
                  tone: _tone(key),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

/// The charts, folded away until the administrator asks for them.
class _ChartsSection extends StatefulWidget {
  const _ChartsSection({required this.dashboard});

  final AdminDashboard dashboard;

  @override
  State<_ChartsSection> createState() => _ChartsSectionState();
}

class _ChartsSectionState extends State<_ChartsSection> {
  var _shown = false;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final still = MediaQuery.disableAnimationsOf(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SecondaryButton(
          label: _shown ? l10n.hideCharts : l10n.showCharts,
          leadingIcon: _shown ? Icons.expand_less : Icons.bar_chart,
          onPressed: () => setState(() => _shown = !_shown),
        ),
        AnimatedSize(
          duration: still ? Duration.zero : const Duration(milliseconds: 250),
          curve: Curves.easeInOut,
          alignment: Alignment.topCenter,
          child: _shown
              ? Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      BarChartCard(
                        title: l10n.chartNewUsers,
                        points: widget.dashboard.newUsersPerMonth,
                        emptyText: l10n.chartNoData,
                      ),
                      const SizedBox(height: 12),
                      BarChartCard(
                        title: l10n.chartDailyPrescriptions,
                        points: widget.dashboard.dailyPrescriptions,
                        emptyText: l10n.chartNoData,
                      ),
                    ],
                  ),
                )
              : const SizedBox(width: double.infinity),
        ),
      ],
    );
  }
}
