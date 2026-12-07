import 'package:equatable/equatable.dart';

/// What the user did with a ringing reminder.
enum AlarmAction {
  /// Opened it, or the phone showed it full screen.
  opened,
  taken,
  snooze,
}

/// A reminder alarm that rang, and what was done with it.
class AlarmEvent extends Equatable {
  const AlarmEvent({
    required this.reminderId,
    required this.minutes,
    this.action = AlarmAction.opened,
    this.ring,
  });

  /// Reads the payload a scheduled alarm carries, such as `3|480`, or
  /// `3|480|2` for the second time it rings again.
  static AlarmEvent? fromPayload(String? payload, {String? actionId}) {
    final parts = (payload ?? '').split('|');
    if (parts.first.isEmpty) return null;
    return AlarmEvent(
      reminderId: parts.first,
      minutes: parts.length > 1 ? int.tryParse(parts[1]) : null,
      ring: parts.length > 2 && parts[2].isNotEmpty ? parts[2] : null,
      action: switch (actionId) {
        takenActionId => AlarmAction.taken,
        snoozeActionId => AlarmAction.snooze,
        _ => AlarmAction.opened,
      },
    );
  }

  static const takenActionId = 'taken';
  static const snoozeActionId = 'snooze';

  /// Which ring of the dose a snoozed alarm is.
  static const snoozedRing = 's';

  static String payload(String reminderId, int minutes, {String? ring}) =>
      ring == null ? '$reminderId|$minutes' : '$reminderId|$minutes|$ring';

  final String reminderId;

  /// The dose's time, in minutes after midnight. Null for an old payload.
  final int? minutes;
  final AlarmAction action;

  /// Which ring of the dose this was, when it was not the first: the number of
  /// the time it rang again, or [snoozedRing]. Null for the first.
  final String? ring;

  @override
  List<Object?> get props => [reminderId, minutes, action, ring];
}
