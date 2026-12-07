import 'package:flutter/material.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';

/// Removes [child] when it is swiped from its end towards its start, in
/// either reading direction.
class SwipeToRemove extends StatelessWidget {
  const SwipeToRemove({
    required Key key,
    required this.onRemove,
    required this.child,
  }) : super(key: key);

  /// Must take [child] off the screen at once.
  final VoidCallback onRemove;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final danger = context.colors.danger;
    return Dismissible(
      key: key!,
      direction: DismissDirection.endToStart,
      onDismissed: (_) => onRemove(),
      background: Container(
        alignment: AlignmentDirectional.centerEnd,
        padding: const EdgeInsets.symmetric(horizontal: 24),
        decoration: BoxDecoration(
          color: danger.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.delete_outline, color: danger),
            Text(
              context.l10n.removeNotification,
              style: Styles.smallParagraphSemiBold.copyWith(color: danger),
            ),
          ],
        ),
      ),
      child: child,
    );
  }
}
