import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:roshita/core/functions/day_of.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/core/utils/service_locator.dart';
import 'package:roshita/features/home/domain/usecases/get_dashboard_use_case.dart';
import 'package:roshita/features/medication_reminders/data/datasource/local/local_notifications_scheduler.dart';
import 'package:roshita/features/medication_reminders/data/datasource/local/reminders_local.dart';
import 'package:roshita/features/medication_reminders/domain/entities/alarm_event.dart';
import 'package:roshita/features/medication_reminders/domain/entities/next_doses.dart';
import 'package:roshita/features/medication_reminders/domain/entities/reminder.dart';
import 'package:roshita/features/medication_reminders/domain/entities/reminder_failure.dart';
import 'package:roshita/features/medication_reminders/domain/entities/reminder_pause.dart';
import 'package:roshita/features/medication_reminders/domain/helpers/follow_ups.dart';
import 'package:roshita/features/medication_reminders/domain/helpers/frequency_times.dart';
import 'package:roshita/features/medication_reminders/domain/helpers/reminder_draft.dart';
import 'package:roshita/features/medication_reminders/domain/repos/reminders_repo/reminders_repo.dart';
import 'package:roshita/features/medication_reminders/domain/usecases/answer_alarm_use_case.dart';
import 'package:roshita/features/medication_reminders/domain/usecases/get_doses_use_case.dart';
import 'package:roshita/features/medication_reminders/domain/usecases/get_answered_doses_use_case.dart';
import 'package:roshita/features/medication_reminders/domain/usecases/get_next_doses_use_case.dart';
import 'package:roshita/features/medication_reminders/domain/usecases/get_reminder_schedule_use_case.dart';
import 'package:roshita/features/medication_reminders/domain/usecases/resolve_launch_alarm_use_case.dart';
import 'package:roshita/features/medication_reminders/domain/usecases/save_reminder_use_case.dart';
import 'package:roshita/features/medication_reminders/domain/usecases/set_reminder_pause_use_case.dart';
import 'package:roshita/features/medication_reminders/domain/usecases/sync_reminders_use_case.dart';
import 'package:roshita/features/notifications/domain/entities/notification_preferences.dart';
import 'package:roshita/features/notifications/domain/repos/notification_preferences_repo/notification_preferences_repo.dart';
import 'package:roshita/features/onboarding/domain/repos/onboarding_repo.dart';

import 'helpers/fake_notifications_plugin.dart';
import 'helpers/sample_backend.dart';
import 'helpers/screen_actions.dart';
import 'helpers/test_app.dart';

/// A Thursday, a little after eight in the morning. The screens read the clock
/// themselves, so their tests work whatever it is.
final _now = DateTime(2026, 12, 3, 8, 5);

Reminder _reminder(
  String name, {
  List<int> times = const [8 * 60, 14 * 60, 20 * 60],
  bool enabled = true,
}) => Reminder(
  id: '',
  medication: name,
  dose: '1 capsule',
  times: times,
  enabled: enabled,
);

Future<Reminder> _save(Reminder reminder, {DateTime? now}) async {
  final saved = await getIt<SaveReminderUseCase>()(reminder, now: now ?? _now);
  expect(saved.isRight(), isTrue, reason: '$saved');
  return (await _reminders()).last;
}

Future<List<Reminder>> _reminders() async =>
    (await getIt<RemindersRepo>().getReminders()).getOrElse(() => const []);

/// The answers and the pause of [day], as the use cases see them.
Future<ReminderPause> _pause() async =>
    (await getIt<RemindersRepo>().getPause()).getOrElse(
      () => const ReminderPause(),
    );

void main() {
  setUpAll(useDeviceTimeZone);

  setUp(() async {
    await setUpDependencies();
    SampleBackend.install(fakeApi);
    await SampleBackend.signIn(SampleBackend.patientEmail);
    await getIt<OnboardingRepo>().complete();
  });

  group('skipping a dose', () {
    Future<Reminder> setUpDay() => _save(_reminder('Amoxicillin'));

    test('is kept apart from what was taken', () async {
      final reminder = await setUpDay();
      final repo = getIt<RemindersRepo>();
      await repo.markSkipped(reminder.id, DateTime(2026, 12, 3, 8));
      final day = (await repo.getDay(_now)).getOrElse(() => throw 'day');
      expect(day.skipped, {
        reminder.id: {8 * 60},
      });
      expect(day.taken, isEmpty);
      // Skipping is not taking: nothing is remembered as the last dose.
      expect((await repo.getLastTaken()).getOrElse(() => null), isNull);
    });

    test('marks the dose, which is then no longer to take', () async {
      final reminder = await setUpDay();
      await getIt<RemindersRepo>().markSkipped(
        reminder.id,
        DateTime(2026, 12, 3, 8),
      );
      final doses = (await getIt<GetDosesUseCase>()(_now))
          .getOrElse(() => const []);
      expect([for (final dose in doses) dose.skipped], [true, false, false]);
      expect([for (final dose in doses) dose.taken], [false, false, false]);
      expect([for (final dose in doses) dose.isPending], [false, true, true]);
    });

    test('is not asked for again on the home, nor counted as taken', () async {
      final reminder = await setUpDay();
      await getIt<RemindersRepo>().markSkipped(
        reminder.id,
        DateTime(2026, 12, 3, 8),
      );
      final summary = (await getIt<GetDashboardUseCase>()(now: _now))
          .getOrElse(() => throw 'summary');
      expect(summary.totalDoses, 3);
      expect(summary.takenDoses, 0);
      expect(summary.nextDoseAt?.hour, 14);
      expect(summary.lastTaken, isNull);
    });

    test('moves on what to take next', () async {
      final amoxicillin = await setUpDay();
      final ibuprofen = await _save(
        _reminder('Ibuprofen', times: [7 * 60, 22 * 60]),
      );
      await getIt<RemindersRepo>().markSkipped(
        ibuprofen.id,
        DateTime(2026, 12, 3, 7),
      );
      final next = (await getIt<GetNextDosesUseCase>()(
        amoxicillin.id,
        now: _now,
      )).getOrElse(() => throw 'doses');
      expect([for (final dose in next.others) dose.at.hour], [22]);
    });

    test('shows in the schedule, for today only', () async {
      final reminder = await setUpDay();
      await getIt<RemindersRepo>().markSkipped(
        reminder.id,
        DateTime(2026, 12, 3, 8),
      );
      final schedule = (await getIt<GetReminderScheduleUseCase>()(
        reminder.id,
        now: _now,
      )).getOrElse(() => throw 'schedule');
      expect(
        [for (final dose in schedule.days.first.doses) dose.skipped],
        [true, false, false],
      );
      expect(schedule.days[1].doses.any((dose) => dose.skipped), isFalse);
    });

    test('is what answering "Skip" does, and it silences the alarm', () async {
      final reminder = await setUpDay();
      await getIt<AnswerAlarmUseCase>().skip(
        AlarmEvent(reminderId: reminder.id, minutes: 8 * 60),
        now: DateTime(2026, 12, 3, 8, 3),
      );
      expect(fakeScheduler.stopped.single, (reminder.id, 8 * 60));
      final day = (await getIt<RemindersRepo>().getDay(_now))
          .getOrElse(() => throw 'day');
      expect(day.skipped[reminder.id], {8 * 60});
      expect(day.taken, isEmpty);
    });

    test('without a dose time uses the time it was answered', () async {
      final reminder = await setUpDay();
      await getIt<AnswerAlarmUseCase>().skip(
        AlarmEvent(reminderId: reminder.id, minutes: null),
        now: DateTime(2026, 12, 3, 8, 3),
      );
      final day = (await getIt<RemindersRepo>().getDay(_now))
          .getOrElse(() => throw 'day');
      expect(day.skipped[reminder.id], {8 * 60 + 3});
    });

    test('is forgotten after a week, as taken doses are', () async {
      final local = RemindersLocal(
        keyValueStore: fakeStore,
        readOwner: () => 'patient',
      );
      await local.markSkipped('1', DateTime(2026, 11, 3, 8));
      await local.markSkipped('1', DateTime(2026, 12, 3, 8));
      expect(local.readSkipped(DateTime(2026, 12, 3)), {
        '1': {8 * 60},
      });
      expect(local.readSkipped(DateTime(2026, 11, 3)), isEmpty);
    });

    test('and taking count as answered', () async {
      final reminder = await setUpDay();
      final repo = getIt<RemindersRepo>();
      await repo.markTaken(reminder.id, DateTime(2026, 12, 3, 8), at: _now);
      await repo.markSkipped(reminder.id, DateTime(2026, 12, 3, 14));
      expect(await getIt<GetAnsweredDosesUseCase>()(_now), {
        reminder.id: {8 * 60, 14 * 60},
      });
      expect(await getIt<GetAnsweredDosesUseCase>()(DateTime(2026, 12, 4)), {});
    });
  });

  group('snoozing', () {
    test('rings again after the minutes chosen', () async {
      final reminder = await _save(_reminder('Amoxicillin'));
      final event = AlarmEvent(reminderId: reminder.id, minutes: 8 * 60);
      for (final minutes in AnswerAlarmUseCase.snoozeChoices) {
        await getIt<AnswerAlarmUseCase>().snooze(
          event,
          now: _now,
          by: Duration(minutes: minutes),
        );
        final (_, dose, at) = fakeScheduler.snoozed.last;
        expect(dose, 8 * 60);
        expect(at, _now.add(Duration(minutes: minutes)));
      }
      expect(fakeScheduler.snoozed, hasLength(4));
    });

    test('is 10 minutes without a choice, the notification button', () async {
      final reminder = await _save(_reminder('Amoxicillin'));
      await getIt<AnswerAlarmUseCase>().snooze(
        AlarmEvent(reminderId: reminder.id, minutes: 8 * 60),
        now: _now,
      );
      expect(fakeScheduler.snoozed.single.$3, DateTime(2026, 12, 3, 8, 15));
    });

    test('has 5, 10, 15 and 30 minutes to choose from', () {
      expect(AnswerAlarmUseCase.snoozeChoices, [5, 10, 15, 30]);
      expect(
        AnswerAlarmUseCase.snoozeChoices,
        contains(AnswerAlarmUseCase.snoozeFor.inMinutes),
      );
    });
  });

  group('pausing every reminder', () {
    Future<void> pauseUntil(DateTime? day) async {
      final done = await getIt<SetReminderPauseUseCase>()(day, now: _now);
      expect(done.isRight(), isTrue, reason: '$done');
    }

    test('keeps them silent until the day they ring again', () {
      final pause = ReminderPause(resumeOn: DateTime(2026, 12, 10));
      expect(pause.pausedOn(DateTime(2026, 12, 3)), isTrue);
      expect(pause.pausedOn(DateTime(2026, 12, 9, 23, 59)), isTrue);
      expect(pause.pausedOn(DateTime(2026, 12, 10)), isFalse);
      expect(const ReminderPause().pausedOn(DateTime(2026, 12, 3)), isFalse);
      final reminder = _reminder('A');
      expect(pause.timesOn(reminder, DateTime(2026, 12, 9)), isEmpty);
      expect(pause.timesOn(reminder, DateTime(2026, 12, 10)), hasLength(3));
    });

    test('must end after today, within a year', () async {
      Future<ReminderError?> refused(DateTime? day) async =>
          (await getIt<SetReminderPauseUseCase>()(
            day,
            now: _now,
          )).fold<ReminderError?>(
            (failure) => (failure as ReminderFailure).error,
            (_) => null,
          );
      expect(await refused(DateTime(2026, 12, 3)), ReminderError.invalidPause);
      expect(await refused(DateTime(2026, 12, 2)), ReminderError.invalidPause);
      expect(await refused(DateTime(2027, 12, 4)), ReminderError.invalidPause);
      expect(await refused(DateTime(2027, 12, 3)), isNull);
      // Without a day the pause ends.
      expect(await refused(null), isNull);
    });

    test('is saved, and schedules the reminders from that day', () async {
      await _save(_reminder('Amoxicillin'));
      await pauseUntil(DateTime(2026, 12, 10, 15));
      expect((await _pause()).resumeOn, DateTime(2026, 12, 10));
      expect(fakeScheduler.resumeOn, DateTime(2026, 12, 10));
      expect(fakeScheduler.scheduled, hasLength(1));

      await pauseUntil(null);
      expect((await _pause()).resumeOn, isNull);
      expect(fakeScheduler.resumeOn, isNull);
      expect(fakeScheduler.scheduled, hasLength(1));
    });

    test('that is over is no pause, so they resume by themselves', () async {
      await _save(_reminder('Amoxicillin'));
      await getIt<RemindersRepo>().setPause(
        ReminderPause(resumeOn: DateTime(2026, 12, 1)),
      );
      final sync = getIt<SyncRemindersUseCase>();
      await sync(now: DateTime(2026, 11, 30));
      expect(fakeScheduler.resumeOn, DateTime(2026, 12, 1));
      await sync(now: _now);
      expect(fakeScheduler.resumeOn, isNull);
    });

    test('changes nothing when notifications are off', () async {
      await _save(_reminder('Amoxicillin'));
      await pauseUntil(DateTime(2026, 12, 10));
      await getIt<NotificationPreferencesRepo>().save(
        const NotificationPreferences(enabled: false),
      );
      await getIt<SyncRemindersUseCase>()(now: _now);
      expect(fakeScheduler.scheduled, isEmpty);
      expect(fakeScheduler.resumeOn, isNull);
    });

    test("takes the days of the pause's doses away", () async {
      await _save(_reminder('Amoxicillin'));
      await pauseUntil(DateTime(2026, 12, 5));
      Future<int> doses(DateTime day) async =>
          (await getIt<GetDosesUseCase>()(day))
              .getOrElse(() => const [])
              .length;
      expect(await doses(_now), 0);
      expect(await doses(DateTime(2026, 12, 4)), 0);
      expect(await doses(DateTime(2026, 12, 5)), 3);
      final summary = (await getIt<GetDashboardUseCase>()(now: _now))
          .getOrElse(() => throw 'summary');
      expect(summary.totalDoses, 0);
      expect(summary.nextDoseAt, isNull);
    });

    test('moves the next doses to the day it ends', () async {
      final amoxicillin = await _save(_reminder('Amoxicillin'));
      await _save(_reminder('Vitamin D', times: [9 * 60]));
      await pauseUntil(DateTime(2026, 12, 6));
      final next = (await getIt<GetNextDosesUseCase>()(
        amoxicillin.id,
        now: _now,
      )).getOrElse(() => throw 'doses');
      expect(next.ofThis?.at, DateTime(2026, 12, 6, 8));
      expect(next.others.single.at, DateTime(2026, 12, 6, 9));
    });

    test('starts the schedule on that day, and says why', () async {
      final reminder = await _save(_reminder('Amoxicillin'));
      Future<ReminderSchedule> schedule() async =>
          (await getIt<GetReminderScheduleUseCase>()(
            reminder.id,
            now: _now,
          )).getOrElse(() => throw 'schedule');
      expect((await schedule()).resumesOn, isNull);

      await pauseUntil(DateTime(2026, 12, 6));
      final paused = await schedule();
      expect(paused.resumesOn, DateTime(2026, 12, 6));
      expect(paused.days.first.day, DateTime(2026, 12, 6));
      // The days of the pause are not part of the fourteen.
      expect(paused.days, hasLength(11));
    });

    test('belongs to the account that made it', () async {
      var owner = 'patient-a';
      final local = RemindersLocal(
        keyValueStore: fakeStore,
        readOwner: () => owner,
      );
      await local.writePause(ReminderPause(resumeOn: DateTime(2026, 12, 10)));
      owner = 'patient-b';
      expect(local.readPause().resumeOn, isNull);
      owner = 'patient-a';
      expect(local.readPause().resumeOn, DateTime(2026, 12, 10));
    });
  });

  group('doses that nobody answered', () {
    ScheduledDose dose(DateTime at) =>
        ScheduledDose(reminder: _reminder('A'), at: at, taken: false);
    String show(List<FollowUp> followUps) => [
      for (final followUp in followUps)
        '${followUp.at.hour}:${followUp.at.minute.toString().padLeft(2, '0')}'
            '#${followUp.number}',
    ].join(' ');

    test('ring again three times, five minutes apart', () {
      expect(
        show(
          followUpsOf(
            [dose(DateTime(2026, 12, 3, 8))],
            DateTime(2026, 12, 3, 8, 2),
            isAnswered: (_) => false,
          ),
        ),
        '8:05#1 8:10#2 8:15#3',
      );
    });

    test('are only those still to come', () {
      final doses = [dose(DateTime(2026, 12, 3, 8))];
      String at(DateTime now) =>
          show(followUpsOf(doses, now, isAnswered: (_) => false));
      expect(at(DateTime(2026, 12, 3, 8, 7)), '8:10#2 8:15#3');
      expect(at(DateTime(2026, 12, 3, 8, 15)), '');
      expect(at(DateTime(2026, 12, 3, 8, 16)), '');
      expect(at(DateTime(2026, 12, 3, 7)), '8:05#1 8:10#2 8:15#3');
    });

    test('are not for a dose that was answered', () {
      expect(
        followUpsOf(
          [dose(DateTime(2026, 12, 3, 8))],
          DateTime(2026, 12, 3, 8, 2),
          isAnswered: (_) => true,
        ),
        isEmpty,
      );
    });

    test(
      'are only for doses less than a day away, less the time they ring',
      () {
        final now = DateTime(2026, 12, 3, 8);
        // A day less fifteen minutes: with the dose that was due a few minutes
        // ago that is never the same time of day twice.
        expect(followUpWindow, const Duration(hours: 23, minutes: 45));
        expect(
          followUpsOf(
            [dose(DateTime(2026, 12, 4, 7, 44))],
            now,
            isAnswered: (_) => false,
          ),
          hasLength(3),
        );
        expect(
          followUpsOf(
            [dose(DateTime(2026, 12, 4, 7, 46))],
            now,
            isAnswered: (_) => false,
          ),
          isEmpty,
        );
      },
    );

    test('never have two doses of the same time of day waiting', () {
      // 8:00 was due two minutes ago: tomorrow's 8:00 is 24 hours after it.
      final now = DateTime(2026, 12, 3, 8, 2);
      final doses = [
        dose(DateTime(2026, 12, 3, 8)),
        dose(DateTime(2026, 12, 4, 8)),
      ];
      final followUps = followUpsOf(doses, now, isAnswered: (_) => false);
      expect(followUps, hasLength(3));
      expect({for (final f in followUps) f.dose.at.day}, {3});
    });

    test('come soonest first, whichever dose they belong to', () {
      expect(
        show(
          followUpsOf(
            [dose(DateTime(2026, 12, 3, 8)), dose(DateTime(2026, 12, 3, 8, 3))],
            DateTime(2026, 12, 3, 8, 1),
            isAnswered: (_) => false,
          ),
        ),
        '8:05#1 8:08#1 8:10#2 8:13#2 8:15#3 8:18#3',
      );
    });

    test('each has a notification of its own, away from the others', () {
      final reminder = Reminder(
        id: '1',
        medication: 'A',
        enabled: true,
        times: [for (var i = 0; i < Reminder.maxTimesPerDay; i++) i * 60],
      );
      final indexes = {
        for (var time = 0; time < Reminder.maxTimesPerDay; time++)
          for (var number = 1; number <= followUpCount; number++)
            LocalNotificationsReminderScheduler.followUpIndex(
              reminder,
              time * 60,
              number,
            ),
      };
      expect(indexes, hasLength(Reminder.maxTimesPerDay * followUpCount));
      // After the doses of a period (16 to 183) and before the snooze (511).
      expect(indexes.every((index) => index >= 192 && index < 228), isTrue);
    });
  });

  group('the times a prescription asks for', () {
    const morning = 8 * 60;
    const evening = 20 * 60;
    const cases = <String, List<int>>{
      'Every 8 hours': [0, morning, 16 * 60],
      'EVERY 8 HOURS': [0, morning, 16 * 60],
      'Take 1 tablet every 8 hours after food': [0, morning, 16 * 60],
      'every 6 hours': [2 * 60, morning, 14 * 60, evening],
      'q12h': [morning, evening],
      'Every 12 hours': [morning, evening],
      'Every 24 hours': [morning],
      'Once daily': [morning],
      'once a day': [morning],
      'Daily': [morning],
      'Every day': [morning],
      'QD': [morning],
      'Twice daily': [morning, evening],
      'twice a day': [morning, evening],
      'BID': [morning, evening],
      '2 times a day': [morning, evening],
      '2x daily': [morning, evening],
      '2/day': [morning, evening],
      'Three times daily': [morning, 14 * 60, evening],
      'TID': [morning, 14 * 60, evening],
      '3 times a day': [morning, 14 * 60, evening],
      'Four times a day': [morning, 12 * 60, 16 * 60, evening],
      'QID': [morning, 12 * 60, 16 * 60, evening],
      '5 times daily': [morning, 11 * 60, 14 * 60, 17 * 60, evening],
      'At bedtime': [22 * 60],
      'Every morning': [morning],
      'Every evening': [evening],
      'Twice daily, morning and evening': [morning, evening],
      'مرتين يوميا': [morning, evening],
      'ثلاث مرات يوميًا': [morning, 14 * 60, evening],
      '٣ مرات يوميا': [morning, 14 * 60, evening],
      'مرة واحدة يوميا': [morning],
      'كل ٨ ساعات': [0, morning, 16 * 60],
      'قبل النوم': [22 * 60],
    };

    for (final MapEntry(key: text, value: times) in cases.entries) {
      test('"$text"', () => expect(timesFromFrequency(text), times));
    }

    for (final text in [
      '',
      '   ',
      'As needed',
      'PRN',
      'when needed',
      'Twice daily as needed',
      'عند الحاجة',
      'Every 1 hour',
      'every other day',
      'Weekly',
      'As directed',
      '13 times a day',
    ]) {
      test('"$text" asks for none', () {
        expect(timesFromFrequency(text), isEmpty);
      });
    }

    test('spread over the day, in order, whatever the number', () {
      for (var count = 2; count <= 12; count++) {
        final times = timesFromFrequency('$count times a day');
        expect(times, hasLength(count), reason: '$count');
        expect(times.first, morning);
        expect(times.last, evening);
        for (var i = 1; i < times.length; i++) {
          expect(times[i], greaterThan(times[i - 1]), reason: '$count');
        }
      }
    });
  });

  group('a reminder made from a prescribed medicine', () {
    test('has its times and the days of the course', () {
      final draft = reminderDraft(
        medication: 'Amoxicillin 500 mg',
        frequency: 'Every 8 hours',
        medicationId: '77',
        endsOn: DateTime(2026, 12, 9),
        today: DateTime(2026, 12, 3, 15),
      );
      expect(draft.id, isEmpty);
      expect(draft.medication, 'Amoxicillin 500 mg');
      expect(draft.medicationId, '77');
      expect(draft.enabled, isTrue);
      expect(draft.ringsAsAlarm, isTrue);
      expect(draft.times, [0, 8 * 60, 16 * 60]);
      expect(
        draft.period,
        ReminderPeriod(
          start: DateTime(2026, 12, 3),
          end: DateTime(2026, 12, 9),
        ),
      );
      expect(draft.period?.days, 7);
    });

    test('is every day for a course with no end', () {
      final draft = reminderDraft(
        medication: 'A',
        frequency: 'Daily',
        today: _now,
      );
      expect(draft.period, isNull);
      expect(draft.times, [8 * 60]);
    });

    test('is every day once the course is over', () {
      final draft = reminderDraft(
        medication: 'A',
        frequency: 'Daily',
        endsOn: DateTime(2026, 12, 2),
        today: _now,
      );
      expect(draft.period, isNull);
    });

    test('lasts a single day when the course ends today', () {
      final draft = reminderDraft(
        medication: 'A',
        frequency: 'Daily',
        endsOn: DateTime(2026, 12, 3, 23),
        today: _now,
      );
      expect(draft.period?.days, 1);
    });

    test('is every day for a course longer than a period can be', () {
      Reminder draft(DateTime end) => reminderDraft(
        medication: 'A',
        frequency: 'Daily',
        endsOn: end,
        today: _now,
      );
      expect(draft(DateTime(2027, 12, 2)).period?.days, 365);
      expect(draft(DateTime(2027, 12, 3)).period, isNull);
    });

    test('has no times when the frequency does not say', () {
      for (final frequency in ['', 'As needed', 'As directed']) {
        final draft = reminderDraft(
          medication: 'A',
          frequency: frequency,
          today: _now,
        );
        expect(draft.times, isEmpty, reason: frequency);
      }
    });
  });

  group('an alarm that started the app', () {
    AlarmEvent event({
      String id = '1',
      int minutes = 8 * 60,
      String? ring,
      AlarmAction action = AlarmAction.opened,
    }) => AlarmEvent(
      reminderId: id,
      minutes: minutes,
      ring: ring,
      action: action,
    );

    Future<AlarmEvent?> resolve(AlarmEvent? launched, DateTime now) =>
        getIt<ResolveLaunchAlarmUseCase>()(launched, now: now);

    setUp(() async {
      await _save(_reminder('Amoxicillin', times: [8 * 60, 14 * 60]));
    });

    test('is shown when it has just rung', () async {
      final launched = event();
      expect(await resolve(launched, DateTime(2026, 12, 3, 8, 1)), launched);
    });

    test(
      'is shown only once, as the phone may start the app with it again',
      () async {
        expect(await resolve(event(), DateTime(2026, 12, 3, 8, 1)), isNotNull);
        expect(await resolve(event(), DateTime(2026, 12, 3, 8, 20)), isNull);
        expect(await resolve(event(), DateTime(2026, 12, 3, 8, 21)), isNull);
      },
    );

    test('is still shown an hour after its time', () async {
      // The last moment: a snooze after the follow-ups can reach that far.
      expect(await resolve(event(), DateTime(2026, 12, 3, 9)), isNotNull);
    });

    test('is not shown more than an hour after its time', () async {
      expect(await resolve(event(), DateTime(2026, 12, 3, 9, 1)), isNull);
      expect(await resolve(event(), DateTime(2026, 12, 3, 15, 2)), isNull);
    });

    test('is not shown when its time is still to come today', () async {
      // 14:00 at 8:05 was yesterday's, long past.
      expect(
        await resolve(event(minutes: 14 * 60), DateTime(2026, 12, 3, 8, 5)),
        isNull,
      );
    });

    test('is not shown once its dose was taken or skipped', () async {
      await getIt<RemindersRepo>().markTaken(
        '1',
        DateTime(2026, 12, 3, 8),
        at: DateTime(2026, 12, 3, 8, 2),
      );
      expect(await resolve(event(), DateTime(2026, 12, 3, 8, 5)), isNull);
      await getIt<RemindersRepo>().markSkipped('1', DateTime(2026, 12, 3, 14));
      expect(
        await resolve(event(minutes: 14 * 60), DateTime(2026, 12, 3, 14, 5)),
        isNull,
      );
    });

    test('is still shown for the dose that is not answered', () async {
      await getIt<RemindersRepo>().markTaken(
        '1',
        DateTime(2026, 12, 3, 8),
        at: DateTime(2026, 12, 3, 8, 2),
      );
      expect(
        await resolve(event(minutes: 14 * 60), DateTime(2026, 12, 3, 14, 5)),
        isNotNull,
      );
    });

    test(
      'is shown from just after midnight for a dose just before it',
      () async {
        await _save(_reminder('Night', times: [23 * 60 + 55]));
        expect(
          await resolve(
            event(id: '2', minutes: 23 * 60 + 55),
            DateTime(2026, 12, 4, 0, 10),
          ),
          isNotNull,
        );
      },
    );

    test('is shown once for each ring, and each day', () async {
      expect(await resolve(event(), DateTime(2026, 12, 3, 8, 1)), isNotNull);
      // The first time it rings again is another alarm, with its own number.
      expect(
        await resolve(event(ring: '1'), DateTime(2026, 12, 3, 8, 6)),
        isNotNull,
      );
      expect(
        await resolve(event(ring: '1'), DateTime(2026, 12, 3, 8, 9)),
        isNull,
      );
      expect(
        await resolve(
          event(ring: AlarmEvent.snoozedRing),
          DateTime(2026, 12, 3, 8, 11),
        ),
        isNotNull,
      );
      // Tomorrow's dose is a new one.
      expect(await resolve(event(), DateTime(2026, 12, 4, 8, 1)), isNotNull);
    });

    test('with an answer is shown once too', () async {
      final taken = event(action: AlarmAction.taken);
      expect(await resolve(taken, DateTime(2026, 12, 3, 8, 1)), taken);
      expect(await resolve(taken, DateTime(2026, 12, 3, 8, 30)), isNull);
    });

    test('is not shown for a reminder that is gone, off or changed', () async {
      expect(
        await resolve(event(id: '99'), DateTime(2026, 12, 3, 8, 1)),
        isNull,
      );
      expect(
        await resolve(event(minutes: 9 * 60), DateTime(2026, 12, 3, 9, 1)),
        isNull,
      );
      final reminder = (await _reminders()).first;
      await getIt<SaveReminderUseCase>()(
        reminder.copyWith(enabled: false),
        now: _now,
      );
      expect(await resolve(event(), DateTime(2026, 12, 3, 8, 1)), isNull);
    });

    test('is not shown without a dose time, or without an alarm', () async {
      expect(await resolve(null, _now), isNull);
      expect(
        await resolve(
          const AlarmEvent(reminderId: '1', minutes: null),
          DateTime(2026, 12, 3, 8, 1),
        ),
        isNull,
      );
    });

    test('says which ring it was, in the payload', () {
      expect(
        AlarmEvent.fromPayload('3|480|2'),
        const AlarmEvent(reminderId: '3', minutes: 480, ring: '2'),
      );
      expect(
        AlarmEvent.fromPayload('3|480'),
        const AlarmEvent(reminderId: '3', minutes: 480),
      );
      expect(AlarmEvent.payload('3', 480), '3|480');
      expect(
        AlarmEvent.payload('3', 480, ring: AlarmEvent.snoozedRing),
        '3|480|s',
      );
      expect(
        const AlarmEvent(reminderId: '3', minutes: 480, ring: '1'),
        isNot(const AlarmEvent(reminderId: '3', minutes: 480)),
      );
    });
  });

  group('a dose taken ahead of its time', () {
    /// Minutes of the day half an hour from now, or null near midnight.
    int? soon() {
      final now = DateTime.now();
      final at = now.add(const Duration(minutes: 30));
      return at.day == now.day ? at.hour * 60 + at.minute : null;
    }

    test('does not ring today, nor in the app', () async {
      final minutes = soon();
      if (minutes == null) return;
      final reminder = await _save(
        _reminder('Amoxicillin', times: [minutes]),
        now: DateTime.now(),
      );
      final plugin = FakeNotificationsPlugin();
      final scheduler = LocalNotificationsReminderScheduler(
        plugin: plugin,
        readAnswered: getIt<GetAnsweredDosesUseCase>().call,
        readTexts: () => fakeReminderTexts,
      );
      await scheduler.scheduleAll([reminder]);
      DateTime dayOfDaily() {
        final at = plugin.waiting.values.single.at;
        return DateTime(at.year, at.month, at.day);
      }

      final today = dayOf(DateTime.now());
      expect(dayOfDaily(), today);

      // What the home's button does.
      await AnswerAlarmUseCase(
        remindersRepo: getIt(),
        reminderScheduler: scheduler,
      ).taken(AlarmEvent(reminderId: reminder.id, minutes: minutes));
      expect(dayOfDaily(), DateTime(today.year, today.month, today.day + 1));

      // And the app does not show it when its time comes.
      final shown = <AlarmEvent>[];
      final listening = scheduler.events.listen(shown.add);
      await scheduler.ring([
        (
          at: DateTime.now(),
          event: AlarmEvent(reminderId: reminder.id, minutes: minutes),
          notificationId: 1,
        ),
      ]);
      await Future<void>.delayed(Duration.zero);
      expect(shown, isEmpty);
      await listening.cancel();
    });
  });

  group('on screen', () {
    testWidgets('a prescribed medicine becomes a reminder to check and save', (
      tester,
    ) async {
      await openApp(tester, AppRouter.medicationPath('77'));
      await tapText(tester, 'Add to Reminder');
      expect(locationOf(tester), AppRouter.newReminderPath);

      // Every 8 hours for 7 days, from the prescription.
      expect(find.text('Amoxicillin 500 mg'), findsOneWidget);
      expect(find.textContaining('12:00'), findsOneWidget);
      expect(find.textContaining('8:00'), findsOneWidget);
      expect(find.textContaining('4:00'), findsOneWidget);
      expect(find.text('Starts'), findsOneWidget);
      expect(find.text('7 days'), findsOneWidget);

      await tapText(tester, 'Save Reminder');
      final saved = (await tester.runAsync(_reminders))!.single;
      expect(saved.medication, 'Amoxicillin 500 mg');
      expect(saved.medicationId, '77');
      expect(saved.times, [0, 8 * 60, 16 * 60]);
      expect(saved.period?.days, 7);
      expect(saved.period?.start, dayOf(DateTime.now()));
      expect(fakeScheduler.scheduled.single.period, isNotNull);
    });

    testWidgets('all reminders can be paused from the reminders screen, and '
        'resumed', (tester) async {
      await tester.runAsync(
        () => _save(_reminder('Amoxicillin'), now: DateTime.now()),
      );
      await openApp(tester, AppRouter.remindersPath);
      expect(find.text('Pause all reminders'), findsOneWidget);
      expect(
        find.text('Nothing rings until the day you choose.'),
        findsOneWidget,
      );

      await tapText(tester, 'Pause all reminders');
      expect(find.byType(DatePickerDialog), findsOneWidget);
      // A week from today, to begin with.
      await tester.tap(find.text('OK'));
      await settle(tester);
      final today = dayOf(DateTime.now());
      final resume = DateTime(today.year, today.month, today.day + 7);
      expect(find.text('Reminders are paused'), findsOneWidget);
      expect(find.textContaining('They ring again from'), findsOneWidget);
      expect(find.text('Pause all reminders'), findsNothing);
      expect(fakeScheduler.resumeOn, resume);
      expect(fakeScheduler.scheduled, hasLength(1));

      await tapText(tester, 'Resume now');
      expect(find.text('Reminders are on again.'), findsOneWidget);
      expect(find.text('Pause all reminders'), findsOneWidget);
      expect(find.text('Reminders are paused'), findsNothing);
      expect(fakeScheduler.resumeOn, isNull);
    });

    testWidgets('a pause can be moved to another day', (tester) async {
      await tester.runAsync(() async {
        await _save(_reminder('Amoxicillin'), now: DateTime.now());
        final today = dayOf(DateTime.now());
        await getIt<RemindersRepo>().setPause(
          ReminderPause(
            resumeOn: DateTime(today.year, today.month, today.day + 3),
          ),
        );
      });
      await openApp(tester, AppRouter.remindersPath);
      expect(find.text('Reminders are paused'), findsOneWidget);
      // Tapping the card asks again, starting from the day it was set to.
      await tapText(tester, 'Reminders are paused');
      expect(find.byType(DatePickerDialog), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await settle(tester);
      expect(find.text('Reminders are paused'), findsOneWidget);
    });

    testWidgets('there is nothing to pause without reminders', (tester) async {
      await openApp(tester, AppRouter.remindersPath);
      expect(find.text('Pause all reminders'), findsNothing);
    });

    testWidgets('a pause that is over is not shown', (tester) async {
      await tester.runAsync(() async {
        await _save(_reminder('Amoxicillin'), now: DateTime.now());
        final today = dayOf(DateTime.now());
        await getIt<RemindersRepo>().setPause(
          ReminderPause(
            resumeOn: DateTime(today.year, today.month, today.day - 1),
          ),
        );
      });
      await openApp(tester, AppRouter.remindersPath);
      expect(find.text('Pause all reminders'), findsOneWidget);
      expect(find.text('Reminders are paused'), findsNothing);
    });

    testWidgets('the schedule and the home say nothing is due while paused', (
      tester,
    ) async {
      await tester.runAsync(() async {
        await _save(_reminder('Amoxicillin'), now: DateTime.now());
        final today = dayOf(DateTime.now());
        await getIt<RemindersRepo>().setPause(
          ReminderPause(
            resumeOn: DateTime(today.year, today.month, today.day + 3),
          ),
        );
      });
      await openApp(tester, AppRouter.homePath);
      expect(find.text('0/0'), findsOneWidget);

      routerOf(tester).go(AppRouter.reminderSchedulePath('1'));
      await settle(tester);
      expect(find.textContaining('nothing rings before'), findsOneWidget);
      // The days of the pause are left out.
      expect(find.text('Today'), findsNothing);
      expect(find.text('Tomorrow'), findsNothing);
    });
  });
}
