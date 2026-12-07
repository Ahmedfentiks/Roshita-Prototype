import 'package:flutter_local_notifications/flutter_local_notifications.dart'
    show DateTimeComponents;
import 'package:flutter_test/flutter_test.dart';
import 'package:roshita/core/functions/day_of.dart';
import 'package:roshita/features/medication_reminders/data/datasource/local/foreground_alarms.dart';
import 'package:roshita/features/medication_reminders/data/datasource/local/local_notifications_scheduler.dart';
import 'package:roshita/features/medication_reminders/domain/entities/alarm_event.dart';
import 'package:roshita/features/medication_reminders/domain/entities/reminder.dart';

import 'helpers/fake_notifications_plugin.dart';

/// The notifications the scheduler puts in place, checked with a fake plugin.
/// The scheduler reads the clock, so each dose is placed a few minutes before
/// it, whatever time the test runs at.

const _idsPerReminder = 512;
const _followUpsFrom = 192;

/// The time of day [minutes] ago, as minutes after midnight.
int _ago(int minutes) {
  final now = DateTime.now();
  return (now.hour * 60 + now.minute - minutes) % (24 * 60);
}

Reminder _reminder(String id, List<int> times, {ReminderPeriod? period}) =>
    Reminder(
      id: id,
      medication: 'Amoxicillin $id',
      enabled: true,
      times: times,
      period: period,
    );

DateTime _day(int offset) {
  final today = dayOf(DateTime.now());
  return DateTime(today.year, today.month, today.day + offset);
}

void main() {
  late FakeNotificationsPlugin plugin;
  late Map<String, Set<int>> answered;
  late LocalNotificationsReminderScheduler scheduler;

  setUpAll(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    useDeviceTimeZone();
  });

  setUp(() {
    plugin = FakeNotificationsPlugin();
    answered = {};
    scheduler = LocalNotificationsReminderScheduler(
      plugin: plugin,
      readAnswered: (_) async => answered,
      readTexts: () => fakeReminderTexts,
    );
  });

  /// The waiting notifications that are follow-ups.
  List<FakeNotification> followUps() => [
    for (final notification in plugin.waiting.values)
      if (notification.id % _idsPerReminder >= _followUpsFrom &&
          notification.id % _idsPerReminder < _followUpsFrom + 36)
        notification,
  ];

  group('a dose that nobody answered', () {
    test('rings again three times, once the app has been left', () async {
      final minutes = _ago(2);
      final reminder = _reminder('1', [minutes]);
      await scheduler.scheduleAll([reminder]);
      // In the app, only the daily reminder waits.
      expect(plugin.waiting.keys, [
        LocalNotificationsReminderScheduler.notificationId('1', 0),
      ]);
      expect(followUps(), isEmpty);

      plugin.log.clear();
      await scheduler.setInForeground(false);
      // Nothing is scheduled twice, which would replace the first.
      expect(plugin.log.toSet(), hasLength(plugin.log.length));
      final later = followUps()..sort((a, b) => a.at.compareTo(b.at));
      expect(
        [for (final f in later) f.id],
        [
          for (var number = 1; number <= 3; number++)
            LocalNotificationsReminderScheduler.notificationId(
              '1',
              LocalNotificationsReminderScheduler.followUpIndex(
                reminder,
                minutes,
                number,
              ),
            ),
        ],
      );
      // Five, ten and fifteen minutes after the dose, once each.
      final dose = DateTime.now().subtract(const Duration(minutes: 2));
      for (final (index, notification) in later.indexed) {
        final expected = DateTime(
          dose.year,
          dose.month,
          dose.day,
          minutes ~/ 60,
          minutes % 60,
        ).add(Duration(minutes: 5 * (index + 1)));
        // Today's dose, not tomorrow's: the same day and time.
        expect(notification.at.day, expected.day);
        expect(notification.at.hour, expected.hour);
        expect(notification.at.minute, expected.minute);
        expect(notification.repeats, isNull);
        expect(notification.payload, contains('$minutes'));
      }
      // The daily reminder is still there, repeating.
      expect(
        plugin
            .waiting[LocalNotificationsReminderScheduler.notificationId(
              '1',
              0,
            )]!
            .repeats,
        DateTimeComponents.time,
      );
      await scheduler.setInForeground(true);
    });

    test('does not ring again once it was answered', () async {
      final minutes = _ago(2);
      answered = {
        '1': {minutes},
      };
      await scheduler.scheduleAll([
        _reminder('1', [minutes]),
      ]);
      await scheduler.setInForeground(false);
      expect(followUps(), isEmpty);
    });

    test('does not ring again for a dose that was silenced', () async {
      final minutes = _ago(2);
      await scheduler.scheduleAll([
        _reminder('1', [minutes]),
      ]);
      await scheduler.stop('1', minutes);
      await scheduler.setInForeground(false);
      expect(followUps(), isEmpty);
    });

    test('still rings again for another dose of the reminder', () async {
      final recent = _ago(2);
      final earlier = _ago(8);
      await scheduler.scheduleAll([
        _reminder('1', [recent, earlier]),
      ]);
      await scheduler.stop('1', earlier);
      await scheduler.setInForeground(false);
      // The dose 2 minutes ago has three, the one silenced none. (The dose
      // 8 minutes ago would have had two left.)
      expect(followUps(), hasLength(3));
    });

    test('is not rung again when the reminder is gone', () async {
      await scheduler.scheduleAll([
        _reminder('1', [_ago(2)]),
      ]);
      await scheduler.scheduleAll(const []);
      await scheduler.setInForeground(false);
      expect(plugin.waiting, isEmpty);
    });

    test('stops ringing when the app is opened again', () async {
      final minutes = _ago(2);
      await scheduler.scheduleAll([
        _reminder('1', [minutes]),
      ]);
      await scheduler.setInForeground(false);
      expect(followUps(), hasLength(3));

      await scheduler.setInForeground(true);
      expect(followUps(), isEmpty);
      // Only the follow-ups went: the daily reminder stays.
      expect(plugin.waiting.keys, [
        LocalNotificationsReminderScheduler.notificationId('1', 0),
      ]);
      expect(plugin.cancelled, hasLength(3));
    });

    test('has no more than the notifications that fit', () async {
      // Twenty reminders: the daily ones use 20 of the 60 a phone may hold.
      await scheduler.scheduleAll([
        for (var i = 1; i <= 20; i++) _reminder('$i', [_ago(2)]),
      ]);
      await scheduler.setInForeground(false);
      expect(plugin.waiting, hasLength(60));
      expect(followUps(), hasLength(40));
      await scheduler.setInForeground(true);
    });

    test('has none when the daily reminders fill the room', () async {
      await scheduler.scheduleAll([
        for (var i = 1; i <= 20; i++)
          _reminder('$i', [_ago(2), _ago(1), _ago(3)]),
      ]);
      await scheduler.setInForeground(false);
      expect(plugin.waiting, hasLength(60));
      expect(followUps(), isEmpty);
    });

    test('is also rung again for a dose of a period', () async {
      final minutes = _ago(2);
      final reminder = _reminder('1', [
        minutes,
      ], period: ReminderPeriod(start: _day(-5), end: _day(5)));
      await scheduler.scheduleAll([reminder]);
      await scheduler.setInForeground(false);
      expect(followUps(), hasLength(3));
    });
  });

  group('while the reminders are paused', () {
    test('a daily reminder first rings on the day they resume', () async {
      final minutes = _ago(2);
      await scheduler.scheduleAll([
        _reminder('1', [minutes]),
      ], resumeOn: _day(3));
      final daily = plugin.waiting.values.single;
      expect(
        dayOf(DateTime(daily.at.year, daily.at.month, daily.at.day)),
        _day(3),
      );
      expect(daily.at.hour, minutes ~/ 60);
      expect(daily.at.minute, minutes % 60);
      expect(daily.repeats, DateTimeComponents.time);
    });

    test('a reminder with a period starts on that day too', () async {
      final reminder = _reminder('1', [
        8 * 60,
      ], period: ReminderPeriod(start: _day(0), end: _day(10)));
      await scheduler.scheduleAll([reminder], resumeOn: _day(3));
      final days = [
        for (final notification in plugin.waiting.values)
          DateTime(
            notification.at.year,
            notification.at.month,
            notification.at.day,
          ),
      ]..sort();
      expect(days.first, _day(3));
      // The last day of the period is still there.
      expect(days.last, _day(10));
      expect(days, hasLength(8));
    });

    test('nothing rings again for a dose before they resume', () async {
      await scheduler.scheduleAll([
        _reminder('1', [_ago(2)]),
      ], resumeOn: _day(2));
      await scheduler.setInForeground(false);
      expect(followUps(), isEmpty);
    });

    test('without a pause they ring from now', () async {
      final minutes = _ago(2);
      await scheduler.scheduleAll([
        _reminder('1', [minutes]),
      ]);
      final daily = plugin.waiting.values.single;
      // The dose was a few minutes ago, so it is tomorrow's, not later.
      expect(
        DateTime(
          daily.at.year,
          daily.at.month,
          daily.at.day,
        ).difference(dayOf(DateTime.now())),
        anyOf(const Duration(days: 1), Duration.zero),
      );
    });
  });

  group('a dose answered ahead of its time', () {
    /// Half an hour from now as minutes of the day, or null when that is
    /// tomorrow, which these tests cannot use.
    int? soon([int minutes = 30]) {
      final now = DateTime.now();
      final at = now.add(Duration(minutes: minutes));
      return at.day == now.day ? at.hour * 60 + at.minute : null;
    }

    DateTime dayOfNotification(FakeNotification notification) => DateTime(
      notification.at.year,
      notification.at.month,
      notification.at.day,
    );

    int dailyId(int index) =>
        LocalNotificationsReminderScheduler.notificationId('1', index);

    test('still rings today while it is not answered', () async {
      final minutes = soon();
      if (minutes == null) return;
      await scheduler.scheduleAll([
        _reminder('1', [minutes]),
      ]);
      expect(dayOfNotification(plugin.waiting[dailyId(0)]!), _day(0));
    });

    test('is tomorrow\'s when the app starts after it was answered', () async {
      final minutes = soon();
      if (minutes == null) return;
      answered = {
        '1': {minutes},
      };
      await scheduler.scheduleAll([
        _reminder('1', [minutes]),
      ]);
      final daily = plugin.waiting[dailyId(0)]!;
      expect(dayOfNotification(daily), _day(1));
      // At the same time of day, and still repeating.
      expect(daily.at.hour * 60 + daily.at.minute, minutes);
      expect(daily.repeats, DateTimeComponents.time);
    });

    test('moves to tomorrow when it is answered meanwhile', () async {
      final minutes = soon();
      if (minutes == null) return;
      await scheduler.scheduleAll([
        _reminder('1', [minutes]),
      ]);
      expect(dayOfNotification(plugin.waiting[dailyId(0)]!), _day(0));

      // The answer is kept, then the scheduler is told, as the app does.
      answered = {
        '1': {minutes},
      };
      await scheduler.stop('1', minutes);
      expect(dayOfNotification(plugin.waiting[dailyId(0)]!), _day(1));
    });

    test('leaves the other doses of the reminder for today', () async {
      final later = soon();
      final sooner = soon(25);
      if (later == null || sooner == null) return;
      await scheduler.scheduleAll([
        _reminder('1', [sooner, later]),
      ]);
      answered = {
        '1': {later},
      };
      await scheduler.stop('1', later);
      expect(dayOfNotification(plugin.waiting[dailyId(0)]!), _day(0));
      expect(dayOfNotification(plugin.waiting[dailyId(1)]!), _day(1));
    });

    test('is taken off the notifications waiting for a period', () async {
      final minutes = soon();
      if (minutes == null) return;
      final reminder = _reminder('1', [
        minutes,
      ], period: ReminderPeriod(start: _day(0), end: _day(3)));
      await scheduler.scheduleAll([reminder]);
      final today = DateTime(
        DateTime.now().year,
        DateTime.now().month,
        DateTime.now().day,
        minutes ~/ 60,
        minutes % 60,
      );
      final todays = LocalNotificationsReminderScheduler.notificationId(
        '1',
        LocalNotificationsReminderScheduler.occurrenceIndex(reminder, today),
      );
      expect(plugin.waiting, contains(todays));
      final before = plugin.waiting.length;

      answered = {
        '1': {minutes},
      };
      await scheduler.stop('1', minutes);
      expect(plugin.waiting, isNot(contains(todays)));
      // The other days of the period are still there.
      expect(plugin.waiting, hasLength(before - 1));
    });

    test('takes its snoozed alarm away too', () async {
      final minutes = soon();
      if (minutes == null) return;
      final reminder = _reminder('1', [minutes]);
      await scheduler.scheduleAll([reminder]);
      await scheduler.snooze(
        reminder,
        minutes,
        DateTime.now().add(const Duration(minutes: 10)),
      );
      final snoozed = LocalNotificationsReminderScheduler.notificationId(
        '1',
        511,
      );
      expect(plugin.waiting, contains(snoozed));

      answered = {
        '1': {minutes},
      };
      await scheduler.stop('1', minutes);
      expect(plugin.waiting, isNot(contains(snoozed)));
    });

    test('is not shown in the app when it comes due', () async {
      final events = <AlarmEvent>[];
      final listening = scheduler.events.listen(events.add);
      answered = {
        '1': {8 * 60},
      };
      ForegroundDose dose(int minutes) => (
        at: DateTime.now(),
        event: AlarmEvent(reminderId: '1', minutes: minutes),
        notificationId: 1,
      );
      await scheduler.scheduleAll([
        _reminder('1', [8 * 60, 14 * 60]),
      ]);
      await scheduler.ring([dose(8 * 60), dose(14 * 60)]);
      await Future<void>.delayed(Duration.zero);
      expect([for (final event in events) event.minutes], [14 * 60]);
      await listening.cancel();
    });
  });

  group('each ring of a dose', () {
    test('is told apart, so one is not taken for another', () async {
      final minutes = _ago(2);
      final reminder = _reminder('1', [minutes]);
      await scheduler.scheduleAll([reminder]);
      await scheduler.snooze(
        reminder,
        minutes,
        DateTime.now().add(const Duration(minutes: 10)),
      );
      await scheduler.setInForeground(false);

      String? payloadOf(int id) => plugin.waiting[id]?.payload;
      // The first ring has none, the snooze its mark, a follow-up its number.
      expect(
        payloadOf(LocalNotificationsReminderScheduler.notificationId('1', 0)),
        '1|$minutes',
      );
      expect(
        payloadOf(LocalNotificationsReminderScheduler.notificationId('1', 511)),
        '1|$minutes|s',
      );
      for (var number = 1; number <= 3; number++) {
        expect(
          payloadOf(
            LocalNotificationsReminderScheduler.notificationId(
              '1',
              LocalNotificationsReminderScheduler.followUpIndex(
                reminder,
                minutes,
                number,
              ),
            ),
          ),
          '1|$minutes|$number',
        );
      }
      await scheduler.setInForeground(true);
    });
  });
}
