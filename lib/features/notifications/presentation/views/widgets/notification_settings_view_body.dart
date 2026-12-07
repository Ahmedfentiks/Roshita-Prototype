import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/app_icon.dart';
import 'package:roshita/core/widgets/icon_badge.dart';
import 'package:roshita/core/widgets/screen_header.dart';
import 'package:roshita/core/widgets/scrollable_content.dart';
import 'package:roshita/features/notifications/domain/entities/notification_preferences.dart';
import 'package:roshita/features/notifications/presentation/manager/notification_preferences/notification_preferences_cubit.dart';
import 'package:roshita/features/notifications/presentation/views/widgets/preference_row.dart';

/// The content of [NotificationSettingsView].
class NotificationSettingsViewBody extends StatelessWidget {
  const NotificationSettingsViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;

    return BlocBuilder<NotificationPreferencesCubit, NotificationPreferences>(
      builder: (context, preferences) {
        final cubit = context.read<NotificationPreferencesCubit>();

        Widget type(
          IconData icon,
          String title,
          String body,
          bool value,
          NotificationPreferences Function(bool) change,
        ) {
          return PreferenceRow(
            leading: IconBadge(icon: AppIconData(icon), size: 40),
            title: title,
            body: body,
            value: preferences.enabled && value,
            onChanged: preferences.enabled
                ? (next) => cubit.update(change(next))
                : null,
          );
        }

        return ScrollableContent(
          children: [
            ScreenHeader(
              title: l10n.notifications,
              onBack: () => context.popOrGo(AppRouter.homePath),
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 8, 12),
              decoration: BoxDecoration(
                color: colors.tint,
                borderRadius: BorderRadius.circular(16),
              ),
              child: PreferenceRow(
                title: l10n.enableNotifications,
                body: l10n.enableNotificationsBody,
                value: preferences.enabled,
                onChanged: (value) =>
                    cubit.update(preferences.copyWith(enabled: value)),
              ),
            ),
            const SizedBox(height: 32),
            Divider(color: colors.tintSoft, height: 1),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                l10n.notificationTypes,
                style: Styles.subtitleSemiBold.copyWith(color: colors.accent),
              ),
            ),
            Divider(color: colors.tintSoft, height: 24),
            const SizedBox(height: 8),
            type(
              Icons.notifications_none,
              l10n.medicationReminders,
              l10n.medicationRemindersBody,
              preferences.medicationReminders,
              (v) => preferences.copyWith(medicationReminders: v),
            ),
            type(
              Icons.assignment_outlined,
              l10n.prescriptionUpdates,
              l10n.prescriptionUpdatesBody,
              preferences.prescriptionUpdates,
              (v) => preferences.copyWith(prescriptionUpdates: v),
            ),
            type(
              Icons.notifications_none,
              l10n.appUpdates,
              l10n.appUpdatesBody,
              preferences.appUpdates,
              (v) => preferences.copyWith(appUpdates: v),
            ),
          ],
        );
      },
    );
  }
}
