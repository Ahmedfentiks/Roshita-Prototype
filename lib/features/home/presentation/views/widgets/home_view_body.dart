import 'package:flutter/material.dart';
import 'package:roshita/core/widgets/loading_placeholder.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/core/manager/load/load_cubit.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/widgets/load_state_view.dart';
import 'package:roshita/core/widgets/scrollable_content.dart';
import 'package:roshita/features/authentication/presentation/manager/session/session_cubit.dart';
import 'package:roshita/features/home/domain/entities/dashboard_summary.dart';
import 'package:roshita/features/home/presentation/manager/navigation_bar/navigation_bar_cubit.dart';
import 'package:roshita/features/home/presentation/views/widgets/last_taken_card.dart';
import 'package:roshita/features/home/presentation/views/widgets/active_prescriptions_card.dart';
import 'package:roshita/features/home/presentation/views/widgets/home_header.dart';
import 'package:roshita/features/home/presentation/views/widgets/patient_id_card.dart';
import 'package:roshita/features/home/presentation/views/widgets/todays_medications_card.dart';
import 'package:roshita/features/medication_reminders/domain/entities/alarm_event.dart';
import 'package:roshita/features/medication_reminders/domain/usecases/answer_alarm_use_case.dart';
import 'package:roshita/features/notifications/domain/entities/notification_feed.dart';
import 'package:roshita/features/notifications/presentation/views/widgets/unread_notifications_builder.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  Future<void> _markTaken(
    BuildContext context,
    DashboardSummary summary,
  ) async {
    final dose = summary.nextDose;
    if (dose == null) return;
    // The same answer as on the alarm, so that the dose does not ring later.
    final answer = context.read<AnswerAlarmUseCase>();
    final saved = await context.read<LoadCubit<DashboardSummary>>().perform(
      () => answer.taken(
        AlarmEvent(reminderId: dose.reminder.id, minutes: dose.minutes),
      ),
    );
    if (context.mounted) {
      context.showMessage(
        saved ? context.l10n.doseMarkedTaken : context.l10n.somethingWentWrong,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<SessionCubit>().state.user;
    final navigation = context.read<NavigationBarCubit>();

    return RefreshIndicator(
      onRefresh: () => Future.wait([
        context.read<LoadCubit<DashboardSummary>>().load(),
        context.read<LoadCubit<NotificationFeed>>().load(),
      ]),
      child: ScrollableContent(
        alwaysScrollable: true,
        children: [
          LoadStateView<DashboardSummary>(
            shape: LoadingShape.summary,
            builder: (context, summary) => Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                UnreadNotificationsBuilder(
                  builder: (context, hasUnread) => HomeHeader(
                    name: user?.firstName ?? '',
                    hasUnread: hasUnread,
                    onNotifications: () =>
                        context.push(AppRouter.notificationsPath),
                    onReminders: () => context.push(AppRouter.remindersPath),
                  ),
                ),
                const SizedBox(height: 32),
                PatientIdCard(
                  patientId: user?.patientId ?? '',
                  avatarPath: user?.avatarPath,
                  onShowId: () => context.push(AppRouter.patientIdPath),
                ),
                const SizedBox(height: 32),
                TodaysMedicationsCard(
                  summary: summary,
                  onSeeAll: () => context.push(AppRouter.remindersPath),
                  onMarkTaken: () => _markTaken(context, summary),
                ),
                const SizedBox(height: 32),
                LastTakenCard(lastTaken: summary.lastTaken),
                const SizedBox(height: 32),
                ActivePrescriptionsCard(
                  summary: summary,
                  onView: () => navigation.navigate(HomeTab.prescriptions),
                ),
                const SizedBox(height: 88),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
