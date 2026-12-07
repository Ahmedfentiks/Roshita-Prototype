import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/features/medication_reminders/presentation/views/helpers/reminder_labels.dart';

class TimeRow extends StatelessWidget {
  const TimeRow({
    super.key,
    required this.minutes,
    required this.onTap,
    required this.onRemove,
  });

  final int minutes;
  final VoidCallback onTap;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsetsDirectional.only(start: 8),
        child: Row(
          children: [
            Icon(Icons.schedule, size: 20, color: colors.accent),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                context.formatMinutes(minutes),
                style: Styles.paragraphMedium.copyWith(color: colors.accent),
              ),
            ),
            IconButton(
              tooltip: context.l10n.removeReminderTime,
              onPressed: onRemove,
              icon: Icon(Icons.close, size: 20, color: colors.textMuted),
            ),
          ],
        ),
      ),
    );
  }
}
