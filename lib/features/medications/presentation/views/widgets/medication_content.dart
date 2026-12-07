import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/activity_pill.dart';
import 'package:roshita/core/widgets/app_card.dart';
import 'package:roshita/core/widgets/info_note.dart';
import 'package:roshita/core/widgets/primary_button.dart';
import 'package:roshita/features/medication_reminders/domain/helpers/reminder_draft.dart';
import 'package:roshita/features/medications/domain/entities/medication.dart';
import 'package:roshita/features/medications/presentation/views/helpers/dose_labels.dart';
import 'package:roshita/features/medications/presentation/views/widgets/medication_fact_row.dart';
import 'package:roshita/features/medications/presentation/views/widgets/medication_hero.dart';

class MedicationContent extends StatelessWidget {
  const MedicationContent({super.key, required this.medication});

  final Medication medication;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final endsOn = medication.endsOn;
    final start = context.formatDate(medication.startedOn);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Center(child: MedicationHero()),
        const SizedBox(height: 8),
        Text(
          medication.name,
          textAlign: TextAlign.center,
          style: Styles.titleSemiBold.copyWith(color: colors.textPrimary),
        ),
        const SizedBox(height: 4),
        Text(
          medication.strength,
          textAlign: TextAlign.center,
          style: Styles.titleMedium.copyWith(color: colors.textSecondary),
        ),
        const SizedBox(height: 8),
        Center(child: ActivityPill(active: medication.isActive, minWidth: 112)),
        const SizedBox(height: 32),
        AppCard(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Column(
            children: [
              MedicationFactRow(
                icon: Icons.description_outlined,
                title: l10n.instructionsTitle,
                body: l10n.doseInstructions(medication),
              ),
              Divider(height: 25, color: colors.tint),
              MedicationFactRow(
                icon: Icons.calendar_month_outlined,
                title: l10n.duration,
                body: endsOn == null
                    ? l10n.sinceDate(start)
                    : medication.isActive
                    ? l10n.untilDate(context.formatDate(endsOn))
                    : l10n.dateRange(start, context.formatDate(endsOn)),
              ),
            ],
          ),
        ),
        const SizedBox(height: 32),
        InfoNote(
          text: l10n.sideEffectsNote,
          style: Styles.paragraphMedium,
          verticalPadding: 16,
        ),
        // A finished course has nothing left to remind about.
        if (medication.isActive) ...[
          const SizedBox(height: 16),
          PrimaryButton(
            label: l10n.addToReminder,
            // The times follow the prescribed frequency and the period runs
            // to the end of the course. The patient checks both before saving.
            onPressed: () => context.push(
              AppRouter.newReminderPath,
              extra: reminderDraft(
                medication: medication.fullName,
                frequency: medication.frequency,
                medicationId: medication.id,
                endsOn: medication.endsOn,
              ),
            ),
          ),
        ],
      ],
    );
  }
}
