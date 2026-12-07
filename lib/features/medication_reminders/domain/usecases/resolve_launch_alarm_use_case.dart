import 'package:roshita/core/functions/day_of.dart';
import 'package:roshita/features/medication_reminders/domain/entities/alarm_event.dart';
import 'package:roshita/features/medication_reminders/domain/repos/reminders_repo/reminders_repo.dart';

/// Decides whether the alarm that started the app should be shown.
///
/// A phone can start the app with the notification it was first opened from
/// again, each time it is started afterwards, so that an old alarm would open
/// for no reason. An alarm is shown only when it is recent, its dose is still
/// to answer, and it has not already been shown.
class ResolveLaunchAlarmUseCase {
  const ResolveLaunchAlarmUseCase({required this.remindersRepo});

  /// How long after its time a dose can still ring: the follow-ups come within
  /// 15 minutes, and a snooze of up to 30 minutes can be chosen after those.
  static const window = Duration(minutes: 60);

  final RemindersRepo remindersRepo;

  /// [launched] as given back, or null when it is not to be shown.
  Future<AlarmEvent?> call(AlarmEvent? launched, {DateTime? now}) async {
    final minutes = launched?.minutes;
    if (launched == null || minutes == null) return null;
    final moment = now ?? DateTime.now();
    // The dose it was for: its latest time that is not still to come.
    var dose = DateTime(moment.year, moment.month, moment.day, 0, minutes);
    if (dose.isAfter(moment)) {
      dose = DateTime(moment.year, moment.month, moment.day - 1, 0, minutes);
    }
    if (moment.difference(dose) > window) return null;

    final record = (await remindersRepo.getDay(dose))
        .fold((_) => null, (record) => record);
    final reminder = record?.reminders
        .where((known) => known.id == launched.reminderId)
        .firstOrNull;
    if (record == null ||
        reminder == null ||
        !reminder.enabled ||
        !reminder.times.contains(minutes) ||
        !record.dose(reminder, dose).isPending) {
      return null;
    }

    // Each ring of each day's dose is shown once.
    final key = [
      launched.reminderId,
      minutes,
      launched.ring ?? '',
      launched.action.name,
      dayOf(dose).toIso8601String(),
    ].join('|');
    final first = (await remindersRepo.claimLaunch(key)).getOrElse(() => false);
    return first ? launched : null;
  }
}
