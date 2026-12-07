import 'dart:async';

import 'package:roshita/features/medication_reminders/domain/entities/alarm_event.dart';
import 'package:roshita/features/medication_reminders/domain/entities/reminder.dart';
import 'package:roshita/features/medication_reminders/domain/repos/reminder_scheduler/reminder_scheduler.dart';

/// Records what would be scheduled on the device.
class FakeReminderScheduler implements ReminderScheduler {
  /// What the device answers when asked.
  var permission = ReminderPermission.granted;
  var permissionRequests = 0;

  /// Whether the last request asked for alarm permissions too.
  var askedForAlarms = false;

  /// The reminders scheduled by the last call.
  var scheduled = <Reminder>[];

  /// The day the last call said they ring from, when they are paused.
  DateTime? resumeOn;

  /// Snoozed alarms, as (reminder, dose time, rings at).
  final snoozed = <(Reminder, int, DateTime)>[];

  /// The alarms silenced, as (reminder ID, dose time).
  final stopped = <(String, int?)>[];

  /// Whether the patient is in the app, as the app last said.
  var inForeground = true;

  final _events = StreamController<AlarmEvent>.broadcast();

  /// Acts as if the user opened or answered an alarm.
  void ring(AlarmEvent event) => _events.add(event);

  @override
  Stream<AlarmEvent> get events => _events.stream;

  @override
  Future<ReminderPermission> requestPermission({bool alarms = false}) async {
    permissionRequests++;
    askedForAlarms = alarms;
    return permission;
  }

  @override
  Future<void> scheduleAll(
    List<Reminder> reminders, {
    DateTime? resumeOn,
  }) async {
    scheduled = List.of(reminders);
    this.resumeOn = resumeOn;
  }

  @override
  Future<void> snooze(Reminder reminder, int minutes, DateTime at) async =>
      snoozed.add((reminder, minutes, at));

  @override
  Future<void> stop(String reminderId, int? minutes) async =>
      stopped.add((reminderId, minutes));

  @override
  Future<void> setInForeground(bool value) async => inForeground = value;
}
