import 'package:equatable/equatable.dart';
import 'package:roshita/core/functions/day_of.dart';
import 'package:roshita/features/medication_reminders/domain/entities/reminder.dart';
import 'package:roshita/features/medication_reminders/domain/entities/reminder_pause.dart';

/// The reminders, with the doses answered on one [day] and the pause. What
/// the screens need to say what is due and what is done.
class ReminderDay extends Equatable {
  const ReminderDay({
    required this.day,
    required this.reminders,
    this.taken = const {},
    this.skipped = const {},
    this.pause = const ReminderPause(),
  });

  /// The day [taken] and [skipped] are known for. Doses of later days cannot
  /// have been answered yet.
  final DateTime day;
  final List<Reminder> reminders;

  /// By reminder ID, the times of [day] in minutes after midnight.
  final Map<String, Set<int>> taken;
  final Map<String, Set<int>> skipped;
  final ReminderPause pause;

  /// When [reminder] is due on [on], in order. Nothing while paused.
  List<DateTime> timesOn(Reminder reminder, DateTime on) =>
      pause.timesOn(reminder, on);

  /// The dose of [reminder] at [at], and how it was answered if it was.
  ScheduledDose dose(Reminder reminder, DateTime at) {
    final minutes = at.hour * 60 + at.minute;
    final known = dayOf(at) == dayOf(day);
    return ScheduledDose(
      reminder: reminder,
      at: at,
      taken: known && (taken[reminder.id]?.contains(minutes) ?? false),
      skipped: known && (skipped[reminder.id]?.contains(minutes) ?? false),
    );
  }

  @override
  List<Object?> get props => [day, reminders, taken, skipped, pause];
}
