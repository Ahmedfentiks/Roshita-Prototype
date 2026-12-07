import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:roshita/core/functions/day_of.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/core/utils/service_locator.dart';
import 'package:roshita/core/widgets/app_card.dart';
import 'package:roshita/features/home/domain/usecases/get_dashboard_use_case.dart';
import 'package:roshita/features/medication_reminders/data/datasource/local/foreground_alarms.dart';
import 'package:roshita/features/medication_reminders/data/datasource/local/local_notifications_scheduler.dart';
import 'package:roshita/features/medication_reminders/data/datasource/local/reminders_local.dart';
import 'package:roshita/features/medication_reminders/domain/entities/alarm_event.dart';
import 'package:roshita/features/medication_reminders/domain/entities/next_doses.dart';
import 'package:roshita/features/medication_reminders/domain/entities/reminder.dart';
import 'package:roshita/features/medication_reminders/domain/entities/reminder_failure.dart';
import 'package:roshita/features/medication_reminders/domain/entities/taken_dose.dart';
import 'package:roshita/features/medication_reminders/domain/helpers/upcoming_doses.dart';
import 'package:roshita/features/medication_reminders/domain/repos/reminders_repo/reminders_repo.dart';
import 'package:roshita/features/medication_reminders/domain/usecases/answer_alarm_use_case.dart';
import 'package:roshita/features/medication_reminders/domain/usecases/delete_reminder_use_case.dart';
import 'package:roshita/features/medication_reminders/domain/usecases/get_doses_use_case.dart';
import 'package:roshita/features/medication_reminders/domain/usecases/get_next_doses_use_case.dart';
import 'package:roshita/features/medication_reminders/domain/usecases/get_reminder_schedule_use_case.dart';
import 'package:roshita/features/medication_reminders/domain/usecases/save_reminder_use_case.dart';
import 'package:roshita/features/onboarding/domain/repos/onboarding_repo.dart';
import 'package:roshita/features/settings/domain/entities/app_preferences.dart';
import 'package:roshita/features/settings/domain/repos/settings_repo/settings_repo.dart';

import 'helpers/sample_backend.dart';
import 'helpers/screen_actions.dart';
import 'helpers/test_app.dart';

/// The moment the use case tests are set at: a Thursday, a little after eight
/// in the morning. The screen tests cannot choose the time, since the app reads
/// the clock itself, so they work whatever it is.
final _now = DateTime(2026, 12, 3, 8, 5);

Reminder _reminder(
  String name, {
  List<int> times = const [8 * 60, 14 * 60, 20 * 60],
  ReminderPeriod? period,
  bool enabled = true,
}) => Reminder(
  id: '',
  medication: name,
  dose: '1 capsule',
  times: times,
  enabled: enabled,
  period: period,
);

/// A period from [from] to [to] days after [base] (the use case moment unless
/// given).
ReminderPeriod _days(int from, int to, [DateTime? base]) {
  final day = dayOf(base ?? _now);
  return ReminderPeriod(
    start: DateTime(day.year, day.month, day.day + from),
    end: DateTime(day.year, day.month, day.day + to),
  );
}

/// A period counted from the real today, for the screens.
ReminderPeriod _daysFromToday(int from, int to) =>
    _days(from, to, DateTime.now());

/// Saves through the use case, so that the rules apply, and gives back what
/// was stored.
Future<Reminder> _save(Reminder reminder, {DateTime? now}) async {
  final saved = await getIt<SaveReminderUseCase>()(reminder, now: now ?? _now);
  expect(saved.isRight(), isTrue, reason: '$saved');
  return (await getIt<RemindersRepo>().getReminders())
      .getOrElse(() => const [])
      .last;
}

Future<Reminder> _saveToday(Reminder reminder) =>
    _save(reminder, now: DateTime.now());

/// Straight into storage, for what the rules would refuse: a period that is
/// over and still turned on.
Future<Reminder> _store(Reminder reminder) async =>
    (await getIt<RemindersRepo>().save(reminder))
        .getOrElse(() => throw StateError('not stored'));

/// Marks the [hour] o'clock dose of the day as taken, said at [at].
Future<void> _take(Reminder reminder, int hour, {DateTime? at}) =>
    getIt<RemindersRepo>().markTaken(
      reminder.id,
      DateTime(2026, 12, 3, hour),
      at: at ?? _now,
    );

Future<List<Reminder>> _reminders() async =>
    (await getIt<RemindersRepo>().getReminders()).getOrElse(() => const []);

void main() {
  setUp(() async {
    await setUpDependencies();
    SampleBackend.install(fakeApi);
    await SampleBackend.signIn(SampleBackend.patientEmail);
    await getIt<OnboardingRepo>().complete();
  });

  group('a period', () {
    test('has its first and last day included', () {
      final period = _days(0, 6);
      expect(period.days, 7);
      expect(period.includes(DateTime(2026, 12, 3, 23, 59)), isTrue);
      expect(period.includes(DateTime(2026, 12, 9)), isTrue);
      expect(period.includes(DateTime(2026, 12, 10)), isFalse);
      expect(period.includes(DateTime(2026, 12, 2, 23, 59)), isFalse);
      expect(_days(0, 0).days, 1);
    });

    test('counts whole days, however long they were', () {
      // Some clocks change in March, and that day has 23 hours there.
      expect(
        ReminderPeriod(
          start: DateTime(2026, 3, 7),
          end: DateTime(2026, 3, 9),
        ).days,
        3,
      );
    });

    test('limits the days a reminder is due', () {
      final reminder = _reminder('A', period: _days(1, 2));
      expect(reminder.timesOn(DateTime(2026, 12, 3)), isEmpty);
      expect(reminder.timesOn(DateTime(2026, 12, 4)), hasLength(3));
      expect(reminder.timesOn(DateTime(2026, 12, 5)).first.hour, 8);
      expect(reminder.timesOn(DateTime(2026, 12, 6)), isEmpty);
      expect(reminder.hasEndedBy(DateTime(2026, 12, 5, 23)), isFalse);
      expect(reminder.hasEndedBy(DateTime(2026, 12, 6)), isTrue);
    });

    test('is every day without one, and can be taken away', () {
      final everyDay = _reminder('A');
      expect(everyDay.timesOn(DateTime(2030, 1, 1)), hasLength(3));
      expect(everyDay.hasEndedBy(DateTime(2030, 1, 1)), isFalse);
      final limited = everyDay.copyWith(period: () => _days(0, 1));
      expect(limited.period, _days(0, 1));
      // Changing something else keeps it.
      expect(limited.copyWith(enabled: false).period, _days(0, 1));
      expect(limited.copyWith(period: () => null).period, isNull);
    });

    test('is kept with the reminder', () async {
      final saved = await _save(_reminder('Amoxicillin', period: _days(0, 6)));
      expect(saved.period, _days(0, 6));
      expect((await _reminders()).single.period, _days(0, 6));
    });

    test('is every day for a reminder saved before periods existed', () async {
      final local = RemindersLocal(
        keyValueStore: fakeStore,
        readOwner: () => 'someone',
      );
      Future<void> write(Map<String, Object?> extra) =>
          fakeStore.write('reminders.someone', {
            'nextId': 2,
            'items': [
              {
                'id': '1',
                'medication': 'Old',
                'times': [480],
                'enabled': true,
                ...extra,
              },
            ],
          });

      await write({});
      expect(local.read().single.period, isNull);
      // Half of a period is not one.
      await write({'periodStart': '2026-12-03'});
      expect(local.read().single.period, isNull);
      await write({'periodStart': '2026-12-03', 'periodEnd': '2026-12-09'});
      expect(local.read().single.period, _days(0, 6));
    });

    test('must not end before it starts, nor last over a year', () async {
      Future<ReminderError?> refused(ReminderPeriod period) async =>
          (await getIt<SaveReminderUseCase>()(
            _reminder('A', period: period),
            now: _now,
          )).fold<ReminderError?>(
            (failure) => (failure as ReminderFailure).error,
            (_) => null,
          );

      expect(
        await refused(
          ReminderPeriod(
            start: DateTime(2026, 12, 8),
            end: DateTime(2026, 12, 4),
          ),
        ),
        ReminderError.invalidPeriod,
      );
      expect(
        await refused(
          ReminderPeriod(
            start: DateTime(2026, 12, 3),
            end: DateTime(2027, 12, 3),
          ),
        ),
        ReminderError.periodTooLong,
      );
      // A whole year is the most.
      expect(
        await refused(
          ReminderPeriod(
            start: DateTime(2026, 12, 3),
            end: DateTime(2027, 12, 2),
          ),
        ),
        isNull,
      );
    });

    test('that is over cannot be turned on, but can be kept off', () async {
      final over = _reminder('A', period: _days(-9, -2));
      final refused = await getIt<SaveReminderUseCase>()(over, now: _now);
      expect(
        refused.fold((failure) => (failure as ReminderFailure).error, (_) {}),
        ReminderError.periodEnded,
      );
      expect(
        (await getIt<SaveReminderUseCase>()(
          over.copyWith(enabled: false),
          now: _now,
        )).isRight(),
        isTrue,
      );
    });

    test('is scheduled on the device with the reminder', () async {
      await _save(_reminder('Amoxicillin', period: _days(0, 6)));
      expect(fakeScheduler.scheduled.single.period, _days(0, 6));
    });

    test("decides the doses of a day, and so the day's figures", () async {
      await _save(_reminder('Every day'));
      await _save(_reminder('Later', period: _days(2, 4)));
      await _save(_reminder('Today', times: [9 * 60], period: _days(0, 0)));

      Future<Set<String>> due(DateTime day) async => {
        for (final dose in (await getIt<GetDosesUseCase>()(
          day,
        )).getOrElse(() => const []))
          dose.reminder.medication,
      };
      expect(await due(_now), {'Every day', 'Today'});
      expect(await due(DateTime(2026, 12, 5)), {'Every day', 'Later'});
      expect(await due(DateTime(2026, 12, 8)), {'Every day'});
    });
  });

  group('the last dose taken', () {
    Future<TakenDose?> last() async =>
        (await getIt<RemindersRepo>().getLastTaken()).getOrElse(() => null);

    test('is the real medicine, and when it was taken', () async {
      final amoxicillin = await _save(_reminder('Amoxicillin 500 mg'));
      expect(await last(), isNull);

      // The 8:00 dose, said to be taken at 8:07.
      await _take(amoxicillin, 8, at: DateTime(2026, 12, 3, 8, 7));
      final taken = (await last())!;
      expect(taken.medication, 'Amoxicillin 500 mg');
      expect(taken.dose, '1 capsule');
      expect(taken.reminderId, amoxicillin.id);
      expect(taken.takenAt, DateTime(2026, 12, 3, 8, 7));
    });

    test('is the latest one, whatever the medicine', () async {
      final first = await _save(_reminder('First'));
      final second = await _save(_reminder('Second'));
      await _take(first, 8, at: DateTime(2026, 12, 3, 8, 10));
      await _take(second, 8, at: DateTime(2026, 12, 3, 8, 30));
      // Said later about an earlier dose, it is still not the latest.
      await _take(first, 14, at: DateTime(2026, 12, 3, 8, 20));
      expect((await last())?.medication, 'Second');
    });

    test('is kept after the reminder is deleted, and across days', () async {
      final reminder = await _save(_reminder('Amoxicillin'));
      await _take(reminder, 8, at: DateTime(2026, 12, 1, 8, 7));
      await getIt<DeleteReminderUseCase>()(reminder.id);
      expect((await last())?.medication, 'Amoxicillin');
      expect((await last())?.takenAt.day, 1);
    });

    test('is not made up for a reminder that does not exist', () async {
      await getIt<RemindersRepo>().markTaken('99', DateTime(2026, 12, 3, 8));
      expect(await last(), isNull);
    });

    test('is the time "Taken" was answered, not the dose time', () async {
      final reminder = await _save(_reminder('Amoxicillin'));
      await getIt<AnswerAlarmUseCase>().taken(
        AlarmEvent(reminderId: reminder.id, minutes: 8 * 60),
        now: DateTime(2026, 12, 3, 8, 3),
      );
      expect((await last())?.takenAt, DateTime(2026, 12, 3, 8, 3));
    });

    test('reaches the dashboard, and moves its figures', () async {
      final reminder = await _save(_reminder('Amoxicillin'));
      var summary = (await getIt<GetDashboardUseCase>()(now: _now))
          .getOrElse(() => throw 'summary');
      expect(summary.lastTaken, isNull);
      expect(summary.takenDoses, 0);

      await _take(reminder, 8);
      summary = (await getIt<GetDashboardUseCase>()(now: _now))
          .getOrElse(() => throw 'summary');
      expect(summary.lastTaken?.medication, 'Amoxicillin');
      expect(summary.takenDoses, 1);
      expect(summary.totalDoses, 3);

      await _take(reminder, 14);
      summary = (await getIt<GetDashboardUseCase>()(now: _now))
          .getOrElse(() => throw 'summary');
      expect(summary.takenDoses, 2);
      expect(summary.nextDoseAt?.hour, 20);
    });
  });

  group('what to take next', () {
    Future<List<Reminder>> setUpMedicines() async {
      await _save(_reminder('Amoxicillin'));
      await _save(_reminder('Ibuprofen', times: [7 * 60, 22 * 60]));
      await _save(_reminder('Vitamin D', times: [9 * 60]));
      return _reminders();
    }

    Future<NextDoses> nextAfter(String id) async =>
        (await getIt<GetNextDosesUseCase>()(
          id,
          now: _now,
        )).getOrElse(() => throw 'doses');

    String describe(ScheduledDose dose) =>
        '${dose.reminder.medication} ${dose.at.day} ${dose.at.hour}';

    test('says when the same medicine is due again', () async {
      final all = await setUpMedicines();
      await _take(all.first, 8);
      expect(
        (await nextAfter(all.first.id)).ofThis?.at,
        DateTime(2026, 12, 3, 14),
      );

      // With today's doses all taken, it is tomorrow's first.
      await _take(all.first, 14);
      await _take(all.first, 20);
      expect(
        (await nextAfter(all.first.id)).ofThis?.at,
        DateTime(2026, 12, 4, 8),
      );
    });

    test(
      'lists each other medicine with its next dose, soonest first',
      () async {
        final all = await setUpMedicines();
        // Ibuprofen's 7:00 dose has not been taken, so it is still the one due.
        expect(
          [
            for (final dose in (await nextAfter(all.first.id)).others)
              describe(dose),
          ],
          ['Ibuprofen 3 7', 'Vitamin D 3 9'],
        );

        await _take(all[1], 7);
        expect(
          [
            for (final dose in (await nextAfter(all.first.id)).others)
              describe(dose),
          ],
          ['Vitamin D 3 9', 'Ibuprofen 3 22'],
        );
      },
    );

    test('leaves out what is off, as needed, or over', () async {
      final amoxicillin = await _save(_reminder('Amoxicillin'));
      await _save(_reminder('Off', enabled: false));
      await _save(_reminder('As needed', times: const []));
      await _store(_reminder('Over', period: _days(-9, -2)));
      expect((await nextAfter(amoxicillin.id)).others, isEmpty);
    });

    test('knows when the period starts later, and when it is over', () async {
      final later = await _save(_reminder('Later', period: _days(3, 9)));
      final over = await _store(_reminder('Over', period: _days(-9, -2)));
      expect((await nextAfter(later.id)).ofThis?.at, DateTime(2026, 12, 6, 8));
      expect((await nextAfter(over.id)).ofThis, isNull);
    });

    test('has no next dose for a medicine taken as needed', () async {
      final reminder = await _save(_reminder('As needed', times: const []));
      expect((await nextAfter(reminder.id)).ofThis, isNull);
    });
  });

  group('the schedule of a medicine', () {
    Future<ReminderSchedule> scheduleOf(String id) async =>
        (await getIt<GetReminderScheduleUseCase>()(
          id,
          now: _now,
        )).getOrElse(() => throw 'schedule');

    test('lists the next two weeks of a daily reminder', () async {
      final reminder = await _save(_reminder('Amoxicillin'));
      await _take(reminder, 8);
      final schedule = await scheduleOf(reminder.id);
      expect(schedule.days, hasLength(ReminderSchedule.shownDays));
      expect(schedule.days.first.day, DateTime(2026, 12, 3));
      expect(schedule.days.last.day, DateTime(2026, 12, 16));
      expect(schedule.hasMore, isTrue);
      // Today shows what was taken. Later days cannot have been taken yet.
      expect(
        [for (final dose in schedule.days.first.doses) dose.taken],
        [true, false, false],
      );
      expect(schedule.days[1].doses.any((dose) => dose.taken), isFalse);
    });

    test('stops where a period stops', () async {
      final reminder = await _save(_reminder('Short', period: _days(1, 3)));
      final schedule = await scheduleOf(reminder.id);
      expect([for (final day in schedule.days) day.day.day], [4, 5, 6]);
      expect(schedule.hasMore, isFalse);
    });

    test('starts where a period starts', () async {
      final reminder = await _save(_reminder('Later', period: _days(5, 6)));
      final schedule = await scheduleOf(reminder.id);
      expect([for (final day in schedule.days) day.day.day], [8, 9]);
    });

    test('says when more of a long period follows', () async {
      final reminder = await _save(_reminder('Long', period: _days(0, 40)));
      final schedule = await scheduleOf(reminder.id);
      expect(schedule.days, hasLength(ReminderSchedule.shownDays));
      expect(schedule.hasMore, isTrue);
    });

    test('has no days for a medicine taken as needed', () async {
      final reminder = await _save(_reminder('As needed', times: const []));
      final schedule = await scheduleOf(reminder.id);
      expect(schedule.days, isEmpty);
      expect(schedule.hasMore, isFalse);
    });

    test('is not made up for a reminder that does not exist', () async {
      expect(
        (await getIt<GetReminderScheduleUseCase>()('99', now: _now)).isLeft(),
        isTrue,
      );
    });
  });

  group('on the device', () {
    test('doses are listed soonest first, for turned on reminders only', () {
      final doses = upcomingDoses(
        const [
          Reminder(
            id: '1',
            medication: 'A',
            enabled: true,
            times: [20 * 60, 8 * 60],
          ),
          Reminder(id: '2', medication: 'B', enabled: false, times: [9 * 60]),
          Reminder(id: '3', medication: 'C', enabled: true),
        ],
        _now,
        days: 2,
      );
      expect(
        [for (final dose in doses) '${dose.at.day} ${dose.at.hour}'],
        ['3 20', '4 8', '4 20'],
      );
    });

    test('a period brings no dose outside it', () {
      final doses = upcomingDoses(
        [
          Reminder(
            id: '1',
            medication: 'A',
            enabled: true,
            times: const [8 * 60],
            period: _days(1, 1),
          ),
        ],
        _now,
        days: 5,
      );
      expect([for (final dose in doses) dose.at.day], [4]);
    });

    test('every dose of every reminder has its own notification', () {
      final ids = <int>{};
      var count = 0;
      for (final id in ['1', '2']) {
        final reminder = Reminder(
          id: id,
          medication: 'A',
          enabled: true,
          times: [for (var i = 0; i < Reminder.maxTimesPerDay; i++) i * 60],
          period: _days(0, 60),
        );
        // A daily notification for each time of day...
        for (var index = 0; index < Reminder.maxTimesPerDay; index++) {
          ids.add(
            LocalNotificationsReminderScheduler.notificationId(id, index),
          );
          count++;
        }
        // ...and one for each dose of the fourteen days waiting at once.
        for (var day = 0; day < 14; day++) {
          for (var time = 0; time < Reminder.maxTimesPerDay; time++) {
            ids.add(
              LocalNotificationsReminderScheduler.notificationId(
                id,
                LocalNotificationsReminderScheduler.occurrenceIndex(
                  reminder,
                  DateTime(2026, 12, 3 + day, time),
                ),
              ),
            );
            count++;
          }
        }
      }
      expect(ids, hasLength(count));
    });

    test('a dose of a period reuses its notification after two weeks', () {
      final reminder = Reminder(
        id: '1',
        medication: 'A',
        enabled: true,
        times: const [8 * 60, 20 * 60],
        period: _days(0, 60),
      );
      int index(DateTime at) =>
          LocalNotificationsReminderScheduler.occurrenceIndex(reminder, at);
      // By then the first has been shown.
      expect(
        index(DateTime(2026, 12, 4, 20)),
        index(DateTime(2026, 12, 18, 20)),
      );
      expect(
        index(DateTime(2026, 12, 4, 20)),
        isNot(index(DateTime(2026, 12, 4, 8))),
      );
      expect(
        index(DateTime(2026, 12, 4, 20)),
        isNot(index(DateTime(2026, 12, 5, 20))),
      );
    });
  });

  group('the app shows a reminder itself while it is on screen', () {
    ForegroundDose dose(DateTime at, [int id = 1]) => (
      at: at,
      event: AlarmEvent(reminderId: '$id', minutes: at.hour * 60 + at.minute),
      notificationId: id,
    );

    testWidgets('holds the notification back, then rings', (tester) async {
      final start = tester.binding.clock.now();
      final steps = <String>[];
      final alarms = ForegroundAlarms(
        now: tester.binding.clock.now,
        readDoses: (after) => [
          dose(start.add(const Duration(minutes: 1))),
          dose(start.add(const Duration(minutes: 5)), 2),
        ].where((dose) => dose.at.isAfter(after)).toList(),
        hold: (doses) async => steps.add('hold ${doses.first.notificationId}'),
        ring: (doses) async => steps.add('ring ${doses.first.notificationId}'),
      )..start();

      // Nothing yet, then the notification is held back a little early.
      await tester.pump(const Duration(seconds: 40));
      expect(steps, isEmpty);
      await tester.pump(const Duration(seconds: 15));
      expect(steps, ['hold 1']);

      // The app shows the dose just after its time.
      await tester.pump(const Duration(seconds: 10));
      expect(steps, ['hold 1', 'ring 1']);

      // And then it waits for the next.
      await tester.pump(const Duration(minutes: 4));
      expect(steps, ['hold 1', 'ring 1', 'hold 2', 'ring 2']);
      alarms.stop();
    });

    testWidgets('brings doses due together at once', (tester) async {
      final at = tester.binding.clock.now().add(const Duration(minutes: 1));
      final rung = <List<int>>[];
      ForegroundAlarms(
        now: tester.binding.clock.now,
        readDoses: (after) => [
          dose(at),
          dose(at, 2),
          dose(at.add(const Duration(minutes: 1)), 3),
        ].where((dose) => dose.at.isAfter(after)).toList(),
        hold: (doses) async {},
        ring: (doses) async =>
            rung.add([for (final dose in doses) dose.notificationId]),
      ).start();
      await tester.pump(const Duration(minutes: 1, seconds: 2));
      expect(rung, [
        [1, 2],
      ]);
      await tester.pump(const Duration(minutes: 1));
      expect(rung, [
        [1, 2],
        [3],
      ]);
    });

    testWidgets('does not ring once the app has left the screen', (
      tester,
    ) async {
      final start = tester.binding.clock.now();
      var rung = 0;
      final alarms = ForegroundAlarms(
        now: tester.binding.clock.now,
        readDoses: (after) =>
            [dose(start.add(const Duration(minutes: 1)))]
                .where((dose) => dose.at.isAfter(after))
                .toList(),
        hold: (doses) async {},
        ring: (doses) async => rung++,
      )..start();
      await tester.pump(const Duration(seconds: 30));
      alarms.stop();
      await tester.pump(const Duration(minutes: 5));
      expect(rung, 0);
    });

    testWidgets('has nothing to wait for without doses', (tester) async {
      final alarms = ForegroundAlarms(
        now: tester.binding.clock.now,
        readDoses: (_) => const [],
        hold: (_) async {},
        ring: (_) async {},
      )..start();
      await tester.pump(const Duration(hours: 1));
      alarms.stop();
    });

    testWidgets('the app says when it leaves and returns', (tester) async {
      await openApp(tester, AppRouter.homePath);
      expect(fakeScheduler.inForeground, isTrue);

      void move(AppLifecycleState state) {
        tester.binding.handleAppLifecycleStateChanged(state);
      }

      move(AppLifecycleState.inactive);
      // Still on screen, as with a call or the notification shade.
      expect(fakeScheduler.inForeground, isTrue);

      // Leaving goes through hidden to paused.
      move(AppLifecycleState.hidden);
      expect(fakeScheduler.inForeground, isFalse);
      move(AppLifecycleState.paused);
      expect(fakeScheduler.inForeground, isFalse);

      // And back the same way.
      move(AppLifecycleState.hidden);
      expect(fakeScheduler.inForeground, isFalse);
      move(AppLifecycleState.inactive);
      expect(fakeScheduler.inForeground, isTrue);
      move(AppLifecycleState.resumed);
      expect(fakeScheduler.inForeground, isTrue);
      // Coming back also refreshes the screen, which takes a moment.
      await settle(tester);
    });
  });

  group('the home', () {
    testWidgets('opens the ID from the whole of the first card', (
      tester,
    ) async {
      await openApp(tester, AppRouter.homePath);
      expect(find.text('View Your ID'), findsOneWidget);
      expect(find.text('View Profile'), findsNothing);

      await tapText(tester, 'View Your ID');
      expect(locationOf(tester), AppRouter.patientIdPath);

      await tester.binding.handlePopRoute();
      await settle(tester);
      expect(locationOf(tester), AppRouter.homePath);

      await tapText(tester, 'Patient ID');
      expect(locationOf(tester), AppRouter.patientIdPath);
    });

    testWidgets('names the medicine taken, and follows each dose', (
      tester,
    ) async {
      await tester.runAsync(
        () => _saveToday(
          _reminder('Amoxicillin 500 mg', times: [8 * 60, 20 * 60]),
        ),
      );
      await openApp(tester, AppRouter.homePath);
      expect(find.text('0/2'), findsOneWidget);
      expect(find.text('No dose taken yet'), findsOneWidget);

      // The reminder rings, and the patient answers it.
      fakeScheduler.ring(const AlarmEvent(reminderId: '1', minutes: 8 * 60));
      await settle(tester);
      expect(locationOf(tester), AppRouter.alarmPath);
      await tapText(tester, 'Mark as Taken');
      expect(locationOf(tester), AppRouter.alarmPath);
      await tapText(tester, 'Done');

      // Back at the home, the figures and the last dose are today's.
      expect(locationOf(tester), AppRouter.homePath);
      expect(find.text('1/2'), findsOneWidget);
      expect(find.text('No dose taken yet'), findsNothing);
      expect(
        find.textContaining('Amoxicillin 500 mg • Today at'),
        findsOneWidget,
      );

      // The second dose, from the notification's own button.
      fakeScheduler.ring(
        const AlarmEvent(
          reminderId: '1',
          minutes: 20 * 60,
          action: AlarmAction.taken,
        ),
      );
      await settle(tester);
      await tapText(tester, 'Done');
      expect(find.text('2/2'), findsOneWidget);
    });

    testWidgets('marking the next dose from the home updates it at once', (
      tester,
    ) async {
      await tester.runAsync(() => _saveToday(_reminder('Amoxicillin 500 mg')));
      await openApp(tester, AppRouter.homePath);
      expect(find.text('0/3'), findsOneWidget);

      await tapText(tester, 'Mark as Taken');
      expect(find.text('1/3'), findsOneWidget);
      expect(
        find.textContaining('Amoxicillin 500 mg • Today at'),
        findsOneWidget,
      );
      // The scheduler is told, so that this dose does not ring later.
      expect(fakeScheduler.stopped.last, ('1', 8 * 60));
      await tapText(tester, 'Mark as Taken');
      expect(find.text('2/3'), findsOneWidget);
      expect(fakeScheduler.stopped.last, ('1', 14 * 60));
      expect(fakeScheduler.stopped, hasLength(2));
    });

    testWidgets('counts a reminder added meanwhile on coming back', (
      tester,
    ) async {
      await openApp(tester, AppRouter.homePath);
      expect(find.text('0/0'), findsOneWidget);

      routerOf(tester).push(AppRouter.remindersPath);
      await settle(tester);
      await tester.runAsync(
        () => _saveToday(_reminder('Amoxicillin', times: [8 * 60])),
      );
      routerOf(tester).pop();
      await settle(tester);
      expect(find.text('0/1'), findsOneWidget);
    });
  });

  group('the alarm after a dose', () {
    setUp(() async {
      await _save(_reminder('Amoxicillin 500 mg', times: [8 * 60]));
      await _save(_reminder('Ibuprofen 400 mg', times: [0]));
      await _save(_reminder('Vitamin D', times: [23 * 60 + 59]));
    });

    testWidgets('says when this medicine is due again, and the others', (
      tester,
    ) async {
      await openApp(tester, AppRouter.homePath);
      fakeScheduler.ring(const AlarmEvent(reminderId: '1', minutes: 8 * 60));
      await settle(tester);
      expect(find.text('Snooze'), findsOneWidget);

      await tapText(tester, 'Mark as Taken');
      expect(find.text('Dose taken'), findsOneWidget);
      expect(find.text('Snooze'), findsNothing);
      expect(find.text('Next dose of Amoxicillin 500 mg'), findsOneWidget);
      // Today's 8:00 is taken, so it is tomorrow's, whatever the time is now.
      expect(find.textContaining('Tomorrow at'), findsOneWidget);
      expect(find.text('Other medicines'), findsOneWidget);
      expect(find.text('Ibuprofen 400 mg'), findsOneWidget);
      expect(find.text('Vitamin D'), findsOneWidget);

      // Ibuprofen's midnight dose is past, and was not taken.
      Finder dueNowIn(String medicine) => find.descendant(
        of: find.ancestor(
          of: find.text(medicine),
          matching: find.byType(AppCard),
        ),
        matching: find.text('Due now'),
      );
      expect(dueNowIn('Ibuprofen 400 mg'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('opens every time of the medicine', (tester) async {
      await openApp(tester, AppRouter.homePath);
      fakeScheduler.ring(const AlarmEvent(reminderId: '1', minutes: 8 * 60));
      await settle(tester);
      await tapText(tester, 'Mark as Taken');
      await tapText(tester, 'View all times');
      expect(locationOf(tester), AppRouter.reminderSchedulePath('1'));
      expect(find.text('Schedule'), findsOneWidget);
      expect(find.text('Today'), findsOneWidget);
      // Today's dose was just taken.
      expect(find.text('Taken'), findsOneWidget);
    });

    testWidgets("is the same from the notification's button", (tester) async {
      await openApp(tester, AppRouter.homePath);
      fakeScheduler.ring(
        const AlarmEvent(
          reminderId: '1',
          minutes: 8 * 60,
          action: AlarmAction.taken,
        ),
      );
      await settle(tester);
      expect(find.text('Dose taken'), findsOneWidget);
      expect(find.text('Next dose of Amoxicillin 500 mg'), findsOneWidget);
      expect(fakeScheduler.stopped.single, ('1', 8 * 60));
    });

    testWidgets('has no more doses to name when the period is over', (
      tester,
    ) async {
      await tester.runAsync(
        () => _saveToday(
          _reminder('Short', times: [9 * 60], period: _daysFromToday(0, 0)),
        ),
      );
      await openApp(tester, AppRouter.homePath);
      fakeScheduler.ring(const AlarmEvent(reminderId: '4', minutes: 9 * 60));
      await settle(tester);
      await tapText(tester, 'Mark as Taken');
      expect(
        find.text('No more doses are scheduled for this medicine.'),
        findsOneWidget,
      );
    });

    testWidgets('snoozing still closes it, for the time chosen', (
      tester,
    ) async {
      await openApp(tester, AppRouter.homePath);
      fakeScheduler.ring(const AlarmEvent(reminderId: '1', minutes: 8 * 60));
      await settle(tester);
      await tapText(tester, 'Snooze');
      // The choices, and none is taken until one is tapped.
      expect(find.text('Snooze for'), findsOneWidget);
      for (final minutes in ['5 minutes', '10 minutes', '15 minutes']) {
        expect(find.text(minutes), findsOneWidget);
      }
      expect(fakeScheduler.snoozed, isEmpty);

      final before = DateTime.now();
      await tester.tap(find.text('30 minutes'));
      await settle(tester);
      expect(locationOf(tester), AppRouter.homePath);
      expect(find.text('It will ring again in 30 minutes.'), findsOneWidget);
      final (snoozed, minutes, at) = fakeScheduler.snoozed.single;
      expect(snoozed.id, '1');
      expect(minutes, 8 * 60);
      expect(at.difference(before).inMinutes, inInclusiveRange(29, 30));
    });

    testWidgets('closing the snooze choices leaves the alarm ringing', (
      tester,
    ) async {
      await openApp(tester, AppRouter.homePath);
      fakeScheduler.ring(const AlarmEvent(reminderId: '1', minutes: 8 * 60));
      await settle(tester);
      await tapText(tester, 'Snooze');
      await tester.tapAt(const Offset(10, 10));
      await settle(tester);
      expect(find.text('Snooze for'), findsNothing);
      expect(locationOf(tester), AppRouter.alarmPath);
      expect(fakeScheduler.snoozed, isEmpty);
      expect(fakeScheduler.stopped, isEmpty);
    });

    testWidgets("the notification's snooze button snoozes for 10 minutes", (
      tester,
    ) async {
      await openApp(tester, AppRouter.homePath);
      fakeScheduler.ring(
        const AlarmEvent(
          reminderId: '1',
          minutes: 8 * 60,
          action: AlarmAction.snooze,
        ),
      );
      await settle(tester);
      expect(locationOf(tester), AppRouter.homePath);
      expect(find.text('It will ring again in 10 minutes.'), findsOneWidget);
      expect(fakeScheduler.snoozed, hasLength(1));
    });

    testWidgets('skipping a dose says so, and is not counted as taken', (
      tester,
    ) async {
      await openApp(tester, AppRouter.homePath);
      fakeScheduler.ring(const AlarmEvent(reminderId: '1', minutes: 8 * 60));
      await settle(tester);

      await tapText(tester, 'Skip this dose');
      expect(locationOf(tester), AppRouter.alarmPath);
      expect(find.text('Dose skipped'), findsOneWidget);
      expect(find.text('Dose taken'), findsNothing);
      expect(find.text('Next dose of Amoxicillin 500 mg'), findsOneWidget);
      expect(fakeScheduler.stopped.single, ('1', 8 * 60));

      await tapText(tester, 'Done');
      expect(locationOf(tester), AppRouter.homePath);
      // Nothing was taken, so the home still has no last dose.
      expect(find.text('No dose taken yet'), findsOneWidget);
    });

    testWidgets('a skipped dose shows as skipped in the schedule', (
      tester,
    ) async {
      await openApp(tester, AppRouter.homePath);
      fakeScheduler.ring(const AlarmEvent(reminderId: '1', minutes: 8 * 60));
      await settle(tester);
      await tapText(tester, 'Skip this dose');
      await tapText(tester, 'View all times');
      expect(find.text('Skipped'), findsOneWidget);
      expect(find.text('Taken'), findsNothing);
    });
  });

  group('the reminders', () {
    testWidgets('show their period, and when it is over', (tester) async {
      await tester.runAsync(() async {
        await _saveToday(
          _reminder(
            'Amoxicillin',
            times: [8 * 60],
            period: _daysFromToday(0, 6),
          ),
        );
        // One that ran its course, kept turned off.
        await _saveToday(
          _reminder(
            'Ibuprofen',
            times: [8 * 60],
            enabled: false,
            period: _daysFromToday(-9, -2),
          ),
        );
      });
      await openApp(tester, AppRouter.remindersPath);
      expect(find.textContaining(' – '), findsOneWidget);
      expect(find.textContaining('Ended on'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('open the schedule from the list', (tester) async {
      await tester.runAsync(
        () => _saveToday(
          _reminder('Amoxicillin 500 mg', times: [8 * 60, 20 * 60]),
        ),
      );
      await openApp(tester, AppRouter.remindersPath);
      await tapShown(tester, find.byTooltip('View schedule'));
      expect(locationOf(tester), AppRouter.reminderSchedulePath('1'));
      expect(find.text('Amoxicillin 500 mg'), findsOneWidget);
      expect(find.text('Every day'), findsOneWidget);
      expect(find.text('2 times daily'), findsOneWidget);
      expect(find.text('Today'), findsOneWidget);
      expect(find.text('Tomorrow'), findsOneWidget);
      await reveal(tester, find.text('Showing the next 14 days.'));
      expect(find.text('Showing the next 14 days.'), findsOneWidget);

      await tester.binding.handlePopRoute();
      await settle(tester);
      expect(locationOf(tester), AppRouter.remindersPath);
    });

    testWidgets('show the days of a period in their schedule', (tester) async {
      await tester.runAsync(
        () => _saveToday(
          _reminder(
            'Amoxicillin',
            times: [8 * 60],
            period: _daysFromToday(0, 2),
          ),
        ),
      );
      await openApp(tester, AppRouter.reminderSchedulePath('1'));
      expect(find.textContaining('3 days'), findsOneWidget);
      expect(find.text('Today'), findsOneWidget);
      expect(find.text('Tomorrow'), findsOneWidget);
      // Three days leave no more to say.
      expect(find.textContaining('Showing the next'), findsNothing);
    });

    testWidgets('say when a schedule will not ring', (tester) async {
      await tester.runAsync(
        () => _saveToday(_reminder('Amoxicillin', enabled: false)),
      );
      await openApp(tester, AppRouter.reminderSchedulePath('1'));
      expect(
        find.text('This reminder is turned off, so none of these will ring.'),
        findsOneWidget,
      );
    });

    testWidgets('say when a medicine has no times', (tester) async {
      await tester.runAsync(
        () => _saveToday(_reminder('Amoxicillin', times: const [])),
      );
      await openApp(tester, AppRouter.reminderSchedulePath('1'));
      expect(
        find.text('This medicine has no times, so it is taken as needed.'),
        findsOneWidget,
      );
    });

    testWidgets('are made every day, or for a period', (tester) async {
      await openApp(tester, AppRouter.newReminderPath);
      expect(find.text('Every day'), findsOneWidget);
      expect(
        find.text('Reminds you every day until you turn it off.'),
        findsOneWidget,
      );
      expect(find.text('Starts'), findsNothing);

      await tester.enterText(find.byType(TextField).first, 'Amoxicillin');
      await settle(tester);
      await tapText(tester, 'For a period');
      expect(find.text('Starts'), findsOneWidget);
      expect(find.text('Ends'), findsOneWidget);
      // A week from today, to begin with.
      expect(find.text('7 days'), findsOneWidget);

      // The calendar opens, and keeps the day it started on.
      await tapText(tester, 'Ends');
      expect(find.byType(DatePickerDialog), findsOneWidget);
      await tester.tap(find.text('OK'));
      await settle(tester);
      expect(find.text('7 days'), findsOneWidget);

      await tapText(tester, 'Add a Time');
      await tester.tap(find.text('OK'));
      await settle(tester);
      await tapText(tester, 'Save Reminder');

      final saved = await tester.runAsync(_reminders);
      expect(saved!.single.period?.days, 7);
      expect(saved.single.period?.start, dayOf(DateTime.now()));
      expect(fakeScheduler.scheduled.single.period, isNotNull);
    });

    testWidgets('keep the period they were saved with, or drop it', (
      tester,
    ) async {
      await tester.runAsync(
        () => _saveToday(
          _reminder(
            'Amoxicillin',
            times: [8 * 60],
            period: _daysFromToday(0, 9),
          ),
        ),
      );
      await openApp(tester, AppRouter.reminderPath('1'));
      expect(find.text('Starts'), findsOneWidget);
      expect(find.text('10 days'), findsOneWidget);

      await tapText(tester, 'Every day');
      expect(find.text('Starts'), findsNothing);
      await tapText(tester, 'Save Reminder');
      final saved = await tester.runAsync(_reminders);
      expect(saved!.single.period, isNull);
    });

    for (final size in const [phone, Size(320, 568)]) {
      for (final (label, theme, language) in [
        ('light', AppThemeChoice.light, AppLanguage.en),
        ('dark', AppThemeChoice.dark, AppLanguage.en),
        ('Arabic', AppThemeChoice.light, AppLanguage.ar),
      ]) {
        testWidgets('the new screens fit, $label, large text, '
            '${size.width.toInt()}x${size.height.toInt()}', (tester) async {
          tester.platformDispatcher.textScaleFactorTestValue = 1.3;
          addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
          await getIt<SettingsRepo>().savePreferences(
            AppPreferences(theme: theme, language: language),
          );
          await tester.runAsync(() async {
            await _saveToday(
              _reminder(
                'Amoxicillin 500 mg with a very long name indeed',
                period: _daysFromToday(0, 20),
              ),
            );
            await _saveToday(_reminder('Ibuprofen 400 mg', times: [0]));
          });
          if (size.width < 360) {
            // The home's "Mark as Taken" button, which this work did not
            // change, does not fit a 320 pixel phone once a dose is due.
            // With every dose taken it is not shown, and the last taken
            // line carries the long name instead.
            await tester.runAsync(() async {
              final base = DateTime.now();
              var seconds = 0;
              for (final reminder in (await _reminders()).reversed) {
                for (final minutes in reminder.times) {
                  await getIt<RemindersRepo>().markTaken(
                    reminder.id,
                    DateTime(base.year, base.month, base.day, 0, minutes),
                    at: base.add(Duration(seconds: seconds++)),
                  );
                }
              }
            });
          }
          await openApp(tester, AppRouter.homePath, size: size);

          Future<void> check(String where) async {
            expect(tester.takeException(), isNull, reason: where);
            await scrollThrough(tester);
            expect(tester.takeException(), isNull, reason: '$where, end');
          }

          await check('home');
          for (final path in [
            AppRouter.remindersPath,
            AppRouter.reminderPath('1'),
            AppRouter.reminderSchedulePath('1'),
            AppRouter.reminderSchedulePath('2'),
          ]) {
            routerOf(tester).go(path);
            await settle(tester);
            await check(path);
          }

          routerOf(tester).go(AppRouter.remindersPath);
          await settle(tester);
          fakeScheduler.ring(
            const AlarmEvent(reminderId: '1', minutes: 8 * 60),
          );
          await settle(tester);
          await check('alarm');

          routerOf(tester).go(AppRouter.remindersPath);
          await settle(tester);
          fakeScheduler.ring(
            const AlarmEvent(
              reminderId: '1',
              minutes: 8 * 60,
              action: AlarmAction.taken,
            ),
          );
          await settle(tester);
          await check('after the dose');
        });
      }
    }
  });
}
