import 'package:roshita/core/functions/day_of.dart';
import 'package:roshita/features/medication_reminders/domain/entities/reminder.dart';
import 'package:roshita/features/medication_reminders/domain/helpers/frequency_times.dart';

/// A reminder for a prescribed medicine, for the patient to check and save. Its
/// times follow the prescribed [frequency], and its period runs from today to
/// the last day of the course, [endsOn], when there is one.
Reminder reminderDraft({
  required String medication,
  required String frequency,
  String? medicationId,
  DateTime? endsOn,
  DateTime? today,
}) {
  final start = dayOf(today ?? DateTime.now());
  final end = endsOn == null ? null : dayOf(endsOn);
  // A course that is over, or longer than a period can be, repeats every day.
  final hasPeriod =
      end != null &&
      !end.isBefore(start) &&
      daysBetween(start, end) + 1 <= ReminderPeriod.maxDays;
  return Reminder(
    id: '',
    medication: medication,
    enabled: true,
    medicationId: medicationId,
    times: timesFromFrequency(frequency),
    period: hasPeriod ? ReminderPeriod(start: start, end: end) : null,
  );
}
