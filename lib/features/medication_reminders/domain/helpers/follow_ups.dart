import 'package:roshita/features/medication_reminders/domain/entities/reminder.dart';

/// A dose that rings again because nobody answered it.
typedef FollowUp = ({ScheduledDose dose, int number, DateTime at});

/// A dose that is not answered rings again this many times...
const followUpCount = 3;

/// ...each this long after the one before.
const followUpEvery = Duration(minutes: 5);

/// How far ahead doses get follow-ups. A dose can still have them for this
/// long after it was due, so a day less that long keeps one time of day from
/// having two doses waiting, each of which would need its own notifications.
final followUpWindow =
    const Duration(hours: 24) - followUpEvery * followUpCount;

/// The times [doses] ring again after [now], soonest first. A dose that
/// [isAnswered] has none, and only doses due within [window] of [now] are
/// looked at, so that what is waiting stays small.
List<FollowUp> followUpsOf(
  Iterable<ScheduledDose> doses,
  DateTime now, {
  required bool Function(ScheduledDose dose) isAnswered,
  Duration? window,
}) {
  final until = now.add(window ?? followUpWindow);
  final all = <FollowUp>[
    for (final dose in doses)
      if (!dose.at.isAfter(until) && !isAnswered(dose))
        for (var number = 1; number <= followUpCount; number++)
          if (dose.at.add(followUpEvery * number).isAfter(now))
            (
              dose: dose,
              number: number,
              at: dose.at.add(followUpEvery * number),
            ),
  ];
  return all..sort((a, b) => a.at.compareTo(b.at));
}
