import 'package:roshita/core/functions/day_of.dart';
import 'package:roshita/features/medication_reminders/domain/entities/reminder.dart';

/// The doses of [reminders] after [after], soonest first, over [days] days
/// from the day of [after]. Reminders that are turned off, or have no times,
/// have none.
List<ScheduledDose> upcomingDoses(
  Iterable<Reminder> reminders,
  DateTime after, {
  int days = 3,
}) {
  final today = dayOf(after);
  final doses = <ScheduledDose>[
    for (final reminder in reminders)
      if (reminder.isScheduled)
        for (var offset = 0; offset < days; offset++)
          for (final at in reminder.timesOn(
            DateTime(today.year, today.month, today.day + offset),
          ))
            if (at.isAfter(after))
              ScheduledDose(reminder: reminder, at: at, taken: false),
  ];
  return doses..sort((a, b) => a.at.compareTo(b.at));
}
