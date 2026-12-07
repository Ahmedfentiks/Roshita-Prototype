import 'package:flutter/material.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/widgets/app_dropdown.dart';
import 'package:roshita/features/medication_reminders/domain/helpers/reminder_suggestions.dart';
import 'package:roshita/features/medication_reminders/presentation/views/helpers/reminder_labels.dart';

/// A drop down of suggested doses for the medicine being named. Choosing one
/// fills the dose.
class DoseSuggestionChips extends StatelessWidget {
  const DoseSuggestionChips({
    super.key,
    required this.medication,
    required this.dose,
    required this.onPick,
  });

  final String medication;

  /// What the dose field holds now, so a matching suggestion shows chosen.
  final String dose;
  final ValueChanged<String> onPick;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final options = {
      for (final suggestion in doseSuggestions(medication))
        suggestion: l10n.doseLabel(suggestion),
    };
    DoseSuggestion? chosen;
    for (final MapEntry(:key, value: text) in options.entries) {
      if (text == dose.trim()) chosen = key;
    }
    return AppDropdown<DoseSuggestion>(
      label: l10n.doseSuggestionsLabel,
      hint: l10n.doseSuggestionHint,
      options: options,
      value: chosen,
      borderColor: context.colors.textMuted,
      onChanged: (value) {
        if (value != null) onPick(options[value]!);
      },
    );
  }
}

/// How often the medicine is taken, and how that relates to eating, as drop
/// downs. Choosing either fills the times; the patient can still change them.
class TimeSuggestionChips extends StatelessWidget {
  const TimeSuggestionChips({
    super.key,
    required this.frequency,
    required this.meal,
    required this.onFrequency,
    required this.onMeal,
  });

  final DoseFrequency? frequency;
  final MealTiming meal;
  final ValueChanged<DoseFrequency> onFrequency;
  final ValueChanged<MealTiming> onMeal;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final note = l10n.mealTimingNote(meal);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppDropdown<DoseFrequency>(
          label: l10n.reminderQuickSetup,
          hint: l10n.reminderFrequencyHint,
          options: {
            for (final option in DoseFrequency.values)
              option: l10n.frequencyLabel(option),
          },
          value: frequency,
          borderColor: context.colors.textMuted,
          onChanged: (value) {
            if (value != null) onFrequency(value);
          },
        ),
        const SizedBox(height: 14),
        AppDropdown<MealTiming>(
          label: l10n.mealTimingLabel,
          hint: l10n.mealAnyTime,
          options: {
            for (final option in MealTiming.values)
              option: l10n.mealTimingName(option),
          },
          value: meal,
          borderColor: context.colors.textMuted,
          onChanged: (value) {
            if (value != null) onMeal(value);
          },
        ),
        if (note != null)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(
              note,
              style: Styles.smallParagraphRegular.copyWith(
                color: context.colors.textMuted,
              ),
            ),
          ),
      ],
    );
  }
}
