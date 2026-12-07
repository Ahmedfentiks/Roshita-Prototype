import 'package:equatable/equatable.dart';
import 'package:roshita/core/functions/day_of.dart';

/// The days a reminder applies, the first and the last included. Without one
/// it repeats every day, until it is turned off.
class ReminderPeriod extends Equatable {
  const ReminderPeriod({required this.start, required this.end});

  /// The longest a period can be.
  static const maxDays = 365;

  /// Both are whole days, at midnight.
  final DateTime start;
  final DateTime end;

  int get days => daysBetween(start, end) + 1;

  bool includes(DateTime day) {
    final date = dayOf(day);
    return !date.isBefore(start) && !date.isAfter(end);
  }

  @override
  List<Object?> get props => [start, end];
}

/// A medication the patient wants to be reminded about, at [times] on each day
/// of its [period], or every day when it has none.
class Reminder extends Equatable {
  const Reminder({
    required this.id,
    required this.medication,
    required this.enabled,
    this.dose = '',
    this.times = const [],
    this.medicationId,
    this.ringsAsAlarm = true,
    this.period,
  });

  /// The most reminders one medication can have in a day.
  static const maxTimesPerDay = 12;

  /// Empty until the reminder is saved for the first time.
  final String id;

  /// The name as the patient reads it, such as "Amoxicillin 500 mg".
  final String medication;

  /// How much to take each time, as written, such as "1 capsule".
  final String dose;

  /// Minutes after midnight, in order. Empty means "as needed", which is never
  /// announced.
  final List<int> times;
  final bool enabled;

  /// The prescribed medication it was made from, if any.
  final String? medicationId;

  /// Rings with the alarm sound until answered, and shows over the lock
  /// screen. Otherwise it is an ordinary notification.
  final bool ringsAsAlarm;

  /// The days it applies to. Null means every day.
  final ReminderPeriod? period;

  int get timesPerDay => times.length;

  /// Whether it sends notifications at all.
  bool get isScheduled => enabled && times.isNotEmpty;

  /// Whether [day] is one of the days it applies to.
  bool isActiveOn(DateTime day) => period?.includes(day) ?? true;

  /// Whether its period is over by [day].
  bool hasEndedBy(DateTime day) {
    final last = period?.end;
    return last != null && dayOf(day).isAfter(last);
  }

  /// When it is due on [day], in order. Nothing outside its period.
  List<DateTime> timesOn(DateTime day) => isActiveOn(day)
      ? [
          for (final minutes in times)
            DateTime(day.year, day.month, day.day, 0, minutes),
        ]
      : const [];

  Reminder copyWith({
    String? id,
    String? medication,
    String? dose,
    List<int>? times,
    bool? enabled,
    bool? ringsAsAlarm,
    ReminderPeriod? Function()? period,
  }) => Reminder(
    id: id ?? this.id,
    medication: medication ?? this.medication,
    dose: dose ?? this.dose,
    times: times ?? this.times,
    enabled: enabled ?? this.enabled,
    medicationId: medicationId,
    ringsAsAlarm: ringsAsAlarm ?? this.ringsAsAlarm,
    period: period == null ? this.period : period(),
  );

  @override
  List<Object?> get props => [
    id,
    medication,
    dose,
    times,
    enabled,
    medicationId,
    ringsAsAlarm,
    period,
  ];
}

/// One dose of a reminder on a given day.
class ScheduledDose extends Equatable {
  const ScheduledDose({
    required this.reminder,
    required this.at,
    required this.taken,
    this.skipped = false,
  });

  final Reminder reminder;
  final DateTime at;
  final bool taken;

  /// Left out on purpose, so it is neither taken nor still to take.
  final bool skipped;

  /// The time of day, in minutes after midnight.
  int get minutes => at.hour * 60 + at.minute;

  /// Whether it is still to take: not taken, and not skipped.
  bool get isPending => !taken && !skipped;

  @override
  List<Object?> get props => [reminder, at, taken, skipped];
}
