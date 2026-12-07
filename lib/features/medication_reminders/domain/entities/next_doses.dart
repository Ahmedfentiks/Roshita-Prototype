import 'package:equatable/equatable.dart';
import 'package:roshita/features/medication_reminders/domain/entities/reminder.dart';

/// What to take next, once the patient has taken a dose.
class NextDoses extends Equatable {
  const NextDoses({this.ofThis, this.others = const []});

  /// The next time to take the medicine just taken. Null when none is
  /// scheduled any more.
  final ScheduledDose? ofThis;

  /// The next dose of each other medicine, soonest first. One that is due
  /// already comes first.
  final List<ScheduledDose> others;

  @override
  List<Object?> get props => [ofThis, others];
}

/// One day of a medicine's schedule.
class ScheduleDay extends Equatable {
  const ScheduleDay({required this.day, required this.doses});

  final DateTime day;
  final List<ScheduledDose> doses;

  @override
  List<Object?> get props => [day, doses];
}

/// Every time a medicine is due over the coming days.
class ReminderSchedule extends Equatable {
  const ReminderSchedule({
    required this.reminder,
    required this.days,
    this.hasMore = false,
    this.resumesOn,
  });

  /// The days shown, from today. A day with no dose is left out.
  static const shownDays = 14;

  final Reminder reminder;
  final List<ScheduleDay> days;

  /// Whether more days follow the last one shown.
  final bool hasMore;

  /// The day reminders ring again, while they are paused. Null otherwise.
  final DateTime? resumesOn;

  @override
  List<Object?> get props => [reminder, days, hasMore, resumesOn];
}
