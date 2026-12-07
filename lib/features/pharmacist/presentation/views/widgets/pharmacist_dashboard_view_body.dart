import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/core/manager/load/load_cubit.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/widgets/content_width.dart';
import 'package:roshita/features/authentication/presentation/manager/session/session_cubit.dart';
import 'package:roshita/features/notifications/domain/entities/notification_feed.dart';
import 'package:roshita/features/notifications/presentation/views/widgets/unread_notifications_builder.dart';
import 'package:roshita/features/pharmacist/domain/entities/pharmacy_activity.dart';
import 'package:roshita/features/pharmacist/domain/entities/pharmacy_patient.dart';
import 'package:roshita/features/pharmacist/presentation/manager/pharmacist_tab/pharmacist_tab_cubit.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/pharmacist_home_header.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/quick_actions_row.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/recent_activity_section.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/recent_patients_section.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/section_header.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/today_activity_card.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription.dart';

/// The content of [PharmacistDashboardView].
class PharmacistDashboardViewBody extends StatelessWidget {
  const PharmacistDashboardViewBody({
    super.key,
    required this.requests,
    required this.onRefreshRequests,
  });

  /// Access requests sent while the app has been open.
  final List<SentAccessRequest> requests;
  final Future<void> Function() onRefreshRequests;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final user = context.watch<SessionCubit>().state.user;
    final tabs = context.read<PharmacistTabCubit>();

    return RefreshIndicator(
      onRefresh: () => Future.wait([
        context.read<LoadCubit<List<Prescription>>>().load(),
        context.read<LoadCubit<DailyDashboard>>().load(),
        context.read<LoadCubit<List<ApprovedPatient>>>().load(),
        context.read<LoadCubit<NotificationFeed>>().load(),
        onRefreshRequests(),
      ]),
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: ContentWidth(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              UnreadNotificationsBuilder(
                builder: (context, hasUnread) => PharmacistHomeHeader(
                  name: user?.firstName ?? '',
                  avatarPath: user?.avatarPath,
                  hasUnread: hasUnread,
                  onNotifications: () =>
                      context.push(AppRouter.notificationsPath),
                  onProfile: () => tabs.navigate(PharmacistTab.profile),
                ),
              ),
              // The sheet with the shortcuts, with rounded top corners that
              // show the header's color behind them.
              ColoredBox(
                color: context.colors.primary,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: context.colors.surface,
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(24),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        SectionHeader(
                          title: l10n.quickActions,
                          icon: Icons.bolt_outlined,
                        ),
                        QuickActionsRow(
                          waitingRequests: requests
                              .where(
                                (request) =>
                                    request.patient.access ==
                                    PatientAccess.pending,
                              )
                              .length,
                        ),
                        SectionHeader(
                          title: l10n.recentPatients,
                          icon: Icons.groups_outlined,
                          onSeeAll: () => tabs.navigate(PharmacistTab.patients),
                        ),
                        const RecentPatientsSection(),
                        SectionHeader(
                          title: l10n.recentActivities,
                          icon: Icons.history,
                          onSeeAll: () =>
                              context.push(AppRouter.notificationsPath),
                        ),
                        RecentActivitySection(requests: requests),
                        const SizedBox(height: 16),
                        TodayActivityCard(
                          onOpenPrescriptions: () =>
                              tabs.navigate(PharmacistTab.prescriptions),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
