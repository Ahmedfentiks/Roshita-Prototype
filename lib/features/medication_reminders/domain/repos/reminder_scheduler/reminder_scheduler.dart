import 'package:roshita/features/medication_reminders/domain/entities/alarm_event.dart';
import 'package:roshita/features/medication_reminders/domain/entities/reminder.dart';

/// What the device lets the app announce.
enum ReminderPermission {
  granted,

  /// Reminders arrive, but the system may hold them back a few minutes, or
  /// will not show them full screen over the lock screen.
  inexact,
  denied,
}

/// Announces reminders with the device's notifications. A reminder that rings
/// as an alarm plays the alarm sound until it is answered, and on Android
/// shows full screen even when the phone is locked.
abstract class ReminderScheduler {
  /// Asks for what reminders need, where the system asks for it.
  Future<ReminderPermission> requestPermission({bool alarms = false});

  /// Replaces every scheduled reminder with [reminders]. An empty list cancels
  /// them all. With [resumeOn] none rings before that day.
  Future<void> scheduleAll(List<Reminder> reminders, {DateTime? resumeOn});

  /// Rings [reminder] again once, at [at].
  Future<void> snooze(Reminder reminder, int minutes, DateTime at);

  /// Silences the alarm of [reminderId] at [minutes] if it is still ringing,
  /// and it does not ring again for that dose.
  Future<void> stop(String reminderId, int? minutes);

  /// Tells it whether the patient is in the app. While they are, a reminder
  /// comes as an [events] entry for the app to show, and its notification is
  /// held back, so that nothing shows over the app. Once they leave, a dose
  /// that nobody answered rings again a few times.
  Future<void> setInForeground(bool inForeground);

  /// Alarms the user opened, or answered from the notification, and reminders
  /// that came due while the patient was in the app.
  Stream<AlarmEvent> get events;
}
