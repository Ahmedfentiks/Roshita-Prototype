import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/app_card.dart';
import 'package:roshita/core/widgets/info_pill.dart';
import 'package:roshita/features/notifications/domain/entities/app_notification.dart';
import 'package:roshita/features/notifications/presentation/views/widgets/notification_menu_button.dart';
import 'package:roshita/features/notifications/presentation/views/widgets/notification_text.dart';

class NotificationCard extends StatelessWidget {
  const NotificationCard({
    super.key,
    required this.notification,
    required this.onTap,
    required this.onMarkRead,
    required this.onRemove,
  });

  final AppNotification notification;
  final VoidCallback onTap;
  final VoidCallback onMarkRead;
  final VoidCallback onRemove;

  /// How long ago it happened, or its date once that was a month ago.
  String _age(BuildContext context) {
    final l10n = context.l10n;
    final at = notification.createdAt.toLocal();
    final age = DateTime.now().difference(at);
    if (age.inHours < 1) {
      // The server's clock may be a little ahead of the phone's.
      return l10n.minutesAgo(age.isNegative ? 0 : age.inMinutes);
    }
    if (age.inDays < 1) return l10n.hoursAgo(age.inHours);
    if (age.inDays <= 30) return l10n.daysAgo(age.inDays);
    return context.formatDate(at);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final (:icon, :title, :body) = describeNotification(l10n, notification);

    return AppCard(
      onTap: onTap,
      borderColor: isDark ? colors.accent : colors.tintSoft,
      // Narrower at the end, where the menu button brings its own space.
      padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 4, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (notification.isNew)
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: Padding(
                padding: const EdgeInsetsDirectional.only(end: 12),
                child: InfoPill(label: l10n.newLabel),
              ),
            ),
          IntrinsicHeight(
            child: Row(
              children: [
                Center(
                  child: Container(
                    width: 80,
                    height: 80,
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                      color: colors.tint,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Icon(icon, size: 48, color: colors.accent),
                  ),
                ),
                const SizedBox(width: 8),
                VerticalDivider(width: 1, color: colors.accent),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        title,
                        style: Styles.paragraphMedium.copyWith(
                          color: colors.accent,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        body,
                        style: Styles.smallParagraphRegular.copyWith(
                          color: colors.textSecondary,
                        ),
                      ),
                      Row(
                        children: [
                          Icon(Icons.schedule, size: 14, color: colors.accent),
                          const SizedBox(width: 8),
                          Flexible(
                            child: Text(
                              _age(context),
                              style: Styles.smallParagraphSemiBold.copyWith(
                                color: colors.accent,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Align(
                  alignment: Alignment.topCenter,
                  child: NotificationMenuButton(
                    onMarkRead: notification.isNew ? onMarkRead : null,
                    onRemove: onRemove,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
