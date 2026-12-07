import 'package:flutter/material.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/widgets/app_menu_button.dart';

enum _NotificationAction { markRead, remove }

/// What can be done with one notification without opening it.
class NotificationMenuButton extends StatelessWidget {
  const NotificationMenuButton({
    super.key,
    required this.onRemove,
    this.onMarkRead,
  });

  final VoidCallback onRemove;

  /// Null once it has been read.
  final VoidCallback? onMarkRead;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AppMenuButton<_NotificationAction>(
      tooltip: l10n.notificationOptions,
      icon: Icon(Icons.more_vert, color: context.colors.textMuted),
      style: IconButton.styleFrom(
        fixedSize: const Size.square(40),
        minimumSize: const Size.square(40),
        padding: EdgeInsets.zero,
      ),
      actions: [
        if (onMarkRead != null)
          (
            value: _NotificationAction.markRead,
            icon: Icons.done,
            label: l10n.markAsRead,
            color: null,
          ),
        // Not red, which is hard to read on the menu. Removing can be undone.
        (
          value: _NotificationAction.remove,
          icon: Icons.delete_outline,
          label: l10n.removeNotification,
          color: null,
        ),
      ],
      onSelected: (action) => switch (action) {
        _NotificationAction.markRead => onMarkRead?.call(),
        _NotificationAction.remove => onRemove(),
      },
    );
  }
}
