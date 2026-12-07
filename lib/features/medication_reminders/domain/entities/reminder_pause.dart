import 'package:equatable/equatable.dart';
import 'package:roshita/core/functions/day_of.dart';
import 'package:roshita/features/medication_reminders/domain/entities/reminder.dart';

/// Every reminder stays silent until [resumeOn], the day they ring again. With
/// no day they are not paused.
class ReminderPause extends Equatable {
  const ReminderPause({this.resumeOn});

  /// The furthest ahead a pause can end.
  static const maxDays = 365;

  /// A whole day, at midnight.
  final DateTime? resumeOn;

  /// Whether reminders are silent on [day].
  bool pausedOn(DateTime day) {
    final resume = resumeOn;
    return resume != null && dayOf(day).isBefore(resume);
  }

  /// When [reminder] is due on [day]: never while paused.
  List<DateTime> timesOn(Reminder reminder, DateTime day) =>
      pausedOn(day) ? const [] : reminder.timesOn(day);

  @override
  List<Object?> get props => [resumeOn];
}
