import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/features/notifications/domain/entities/app_notification.dart';
import 'package:roshita/features/notifications/presentation/views/widgets/notification_filter_chip.dart';

class NotificationFilterBar extends StatelessWidget {
  const NotificationFilterBar({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  /// Null is the "All" filter.
  final NotificationCategory? selected;
  final ValueChanged<NotificationCategory?> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final filters = [
      (null, Icons.notifications_none, l10n.filterAllNotifications),
      (
        NotificationCategory.access,
        Icons.verified_outlined,
        l10n.filterAccessRequests,
      ),
      (
        NotificationCategory.prescriptions,
        Icons.assignment_outlined,
        l10n.prescriptionsTitle,
      ),
    ];

    return DecoratedBox(
      decoration: BoxDecoration(
        color: context.colors.surface,
        borderRadius: BorderRadius.circular(20),
      ),
      // The three filters shrink together on narrow screens.
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minWidth: 358),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              for (final (category, icon, label) in filters)
                NotificationFilterChip(
                  icon: icon,
                  label: label,
                  selected: selected == category,
                  onTap: () => onSelected(category),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
