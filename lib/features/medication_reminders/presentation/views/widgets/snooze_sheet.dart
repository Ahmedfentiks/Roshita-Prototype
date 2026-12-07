import 'package:flutter/material.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/features/medication_reminders/domain/usecases/answer_alarm_use_case.dart';

/// Asks how many minutes to snooze an alarm for. Gives back null when the
/// sheet is closed without a choice.
Future<int?> showSnoozeSheet(BuildContext context) => showModalBottomSheet<int>(
  context: context,
  backgroundColor: context.colors.surface,
  useSafeArea: true,
  showDragHandle: true,
  builder: (sheet) => SingleChildScrollView(
    padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          sheet.l10n.snoozeFor,
          style: Styles.subtitleSemiBold.copyWith(
            color: sheet.colors.textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        for (final minutes in AnswerAlarmUseCase.snoozeChoices)
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.snooze, color: sheet.colors.accent),
            title: Text(
              sheet.l10n.snoozeMinutes(minutes),
              style: Styles.paragraphMedium.copyWith(
                color: sheet.colors.textPrimary,
              ),
            ),
            onTap: () => Navigator.of(sheet).pop(minutes),
          ),
      ],
    ),
  ),
);
