import 'package:flutter_test/flutter_test.dart';
import 'package:roshita/core/utils/storage/key_value_store.dart';
import 'package:roshita/core/utils/service_locator.dart';
import 'package:roshita/features/home/domain/usecases/get_dashboard_use_case.dart';
import 'package:roshita/features/medication_reminders/data/datasource/local/local_notifications_scheduler.dart';
import 'package:roshita/features/medication_reminders/data/datasource/local/reminders_local.dart';
import 'package:roshita/features/medication_reminders/domain/entities/alarm_event.dart';
import 'package:roshita/features/medication_reminders/domain/entities/reminder.dart';
import 'package:roshita/features/medication_reminders/domain/repos/reminder_scheduler/reminder_scheduler.dart';
import 'package:roshita/features/medication_reminders/domain/repos/reminders_repo/reminders_repo.dart';
import 'package:roshita/features/medication_reminders/domain/entities/reminder_failure.dart';
import 'package:roshita/features/medication_reminders/domain/usecases/sync_reminders_use_case.dart';
import 'package:roshita/features/medication_reminders/domain/usecases/save_reminder_use_case.dart';
import 'package:roshita/features/medication_reminders/domain/usecases/delete_reminder_use_case.dart';
import 'package:roshita/features/medication_reminders/domain/usecases/get_doses_use_case.dart';
import 'package:roshita/features/medication_reminders/domain/usecases/answer_alarm_use_case.dart';
import 'package:roshita/features/notifications/domain/entities/notification_preferences.dart';
import 'package:roshita/features/notifications/domain/repos/notification_preferences_repo/notification_preferences_repo.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

import 'helpers/sample_backend.dart';
import 'helpers/test_app.dart';

const _amoxicillin = Reminder(
  id: '',
  medication: '  Amoxicillin 500 mg ',
  dose: ' 1 capsule ',
  times: [20 * 60, 8 * 60, 14 * 60, 8 * 60],
  enabled: true,
);

void main() {
  setUp(() async {
    await setUpDependencies();
    SampleBackend.install(fakeApi);
    await SampleBackend.signIn(SampleBackend.patientEmail);
  });

  group('saving a reminder', () {
    test('cleans it up, stores it and schedules every time', () async {
      final result = await getIt<SaveReminderUseCase>()(_amoxicillin);

      expect(
        result.getOrElse(() => ReminderPermission.denied),
        ReminderPermission.granted,
      );
      final saved = (await getIt<RemindersRepo>().getReminders()).getOrElse(
        () => const [],
      );
      expect(saved, hasLength(1));
      expect(saved.single.id, isNotEmpty);
      expect(saved.single.medication, 'Amoxicillin 500 mg');
      expect(saved.single.dose, '1 capsule');
      // Duplicates removed, in time order.
      expect(saved.single.times, [8 * 60, 14 * 60, 20 * 60]);
      expect(fakeScheduler.scheduled, saved);
      expect(fakeScheduler.permissionRequests, 1);
    });

    test('needs a medication name', () async {
      final result = await getIt<SaveReminderUseCase>()(
        _amoxicillin.copyWith(medication: '   '),
      );
      expect(
        result.fold((failure) => failure, (_) => null),
        isA<ReminderFailure>().having(
          (failure) => failure.error,
          'error',
          ReminderError.emptyMedication,
        ),
      );
      expect(fakeScheduler.scheduled, isEmpty);
    });

    test('refuses more than 12 times a day', () async {
      final result = await getIt<SaveReminderUseCase>()(
        _amoxicillin.copyWith(times: [for (var i = 0; i < 13; i++) i * 60]),
      );
      expect(result.isLeft(), isTrue);
    });

    test('says when the device blocks notifications', () async {
      fakeScheduler.permission = ReminderPermission.denied;
      final result = await getIt<SaveReminderUseCase>()(_amoxicillin);
      expect(
        result.getOrElse(() => ReminderPermission.granted),
        ReminderPermission.denied,
      );
      // It is still saved, and scheduled for when they are allowed.
      expect(fakeScheduler.scheduled, hasLength(1));
    });

    test('an as-needed reminder is kept but never announced', () async {
      await getIt<SaveReminderUseCase>()(_amoxicillin.copyWith(times: []));
      expect(fakeScheduler.scheduled, isEmpty);
      expect(fakeScheduler.permissionRequests, 0);
    });
  });

  test(
    'turning a reminder off cancels it, and on again schedules it',
    () async {
      final save = getIt<SaveReminderUseCase>();
      await save(_amoxicillin);
      final saved = (await getIt<RemindersRepo>().getReminders())
          .getOrElse(() => const [])
          .single;

      await save(saved.copyWith(enabled: false));
      expect(fakeScheduler.scheduled, isEmpty);

      await save(saved.copyWith(enabled: true));
      expect(fakeScheduler.scheduled.single.id, saved.id);
    },
  );

  test('deleting a reminder cancels it', () async {
    await getIt<SaveReminderUseCase>()(_amoxicillin);
    final id = (await getIt<RemindersRepo>().getReminders())
        .getOrElse(() => const [])
        .single
        .id;

    await getIt<DeleteReminderUseCase>()(id);

    expect(fakeScheduler.scheduled, isEmpty);
    expect(
      (await getIt<RemindersRepo>().getReminders()).getOrElse(() => const []),
      isEmpty,
    );
  });

  test('notification settings decide whether anything is scheduled', () async {
    await getIt<SaveReminderUseCase>()(_amoxicillin);
    final preferences = getIt<NotificationPreferencesRepo>();
    final sync = getIt<SyncRemindersUseCase>();

    await preferences.save(
      const NotificationPreferences(medicationReminders: false),
    );
    await sync();
    expect(fakeScheduler.scheduled, isEmpty);

    await preferences.save(const NotificationPreferences(enabled: false));
    await sync();
    expect(fakeScheduler.scheduled, isEmpty);

    await preferences.save(const NotificationPreferences());
    await sync();
    expect(fakeScheduler.scheduled, hasLength(1));
  });

  test(
    'signing out cancels the reminders, signing in again restores them',
    () async {
      await getIt<SaveReminderUseCase>()(_amoxicillin);
      final sync = getIt<SyncRemindersUseCase>();

      await sync(signedIn: false);
      expect(fakeScheduler.scheduled, isEmpty);

      await sync();
      expect(fakeScheduler.scheduled, hasLength(1));
    },
  );

  test("a reminder belongs to the account that made it", () async {
    final store = InMemoryKeyValueStore();
    var owner = 'patient-a';
    final local = RemindersLocal(keyValueStore: store, readOwner: () => owner);
    await local.save(_amoxicillin);

    owner = 'patient-b';
    expect(local.read(), isEmpty);
    owner = 'patient-a';
    expect(local.read(), hasLength(1));

    owner = '';
    expect(local.read, throwsStateError);
  });

  group("today's doses", () {
    test('mark what was taken, and the dashboard counts it', () async {
      await getIt<SaveReminderUseCase>()(_amoxicillin);
      final reminder = (await getIt<RemindersRepo>().getReminders())
          .getOrElse(() => const [])
          .single;
      final now = DateTime.now();
      final eight = DateTime(now.year, now.month, now.day, 8);

      await getIt<RemindersRepo>().markTaken(reminder.id, eight);

      final doses = (await getIt<GetDosesUseCase>()(now))
          .getOrElse(() => const []);
      expect([for (final dose in doses) dose.at.hour], [8, 14, 20]);
      expect([for (final dose in doses) dose.taken], [true, false, false]);

      final summary = (await getIt<GetDashboardUseCase>()(now: now))
          .fold((failure) => fail('$failure'), (summary) => summary);
      expect(summary.totalDoses, 3);
      expect(summary.takenDoses, 1);
      expect(summary.nextDoseAt?.hour, 14);
      expect(summary.lastTaken?.medication, 'Amoxicillin 500 mg');
      expect(summary.lastTaken?.dose, '1 capsule');
      // The sample backend's prescription is current.
      expect(summary.activePrescriptions, 1);
      expect(summary.activeMedications, 1);
    });

    test('a turned off reminder has no doses', () async {
      await getIt<SaveReminderUseCase>()(_amoxicillin.copyWith(enabled: false));
      final doses = (await getIt<GetDosesUseCase>()(DateTime.now()))
          .getOrElse(() => const []);
      expect(doses, isEmpty);
    });

    test('old taken doses are forgotten', () async {
      final local = RemindersLocal(
        keyValueStore: fakeStore,
        readOwner: () => 'patient',
      );
      final today = DateTime(2026, 11, 29, 8);
      await local.markTaken('1', today.subtract(const Duration(days: 30)));
      await local.markTaken('1', today);
      expect(local.readTaken(today), {
        '1': {8 * 60},
      });
      expect(
        local.readTaken(today.subtract(const Duration(days: 30))),
        isEmpty,
      );
    });
  });

  group('alarms', () {
    Future<Reminder> saved() async {
      await getIt<SaveReminderUseCase>()(_amoxicillin);
      return (await getIt<RemindersRepo>().getReminders())
          .getOrElse(() => const [])
          .single;
    }

    test('reminders ring as alarms unless turned off', () async {
      final reminder = await saved();
      expect(reminder.ringsAsAlarm, isTrue);
      expect(fakeScheduler.askedForAlarms, isTrue);

      await getIt<SaveReminderUseCase>()(
        reminder.copyWith(ringsAsAlarm: false),
      );
      expect(fakeScheduler.scheduled.single.ringsAsAlarm, isFalse);
      expect(fakeScheduler.askedForAlarms, isFalse);
    });

    test('the payload names the reminder and the dose time', () {
      final event = AlarmEvent.fromPayload(
        AlarmEvent.payload('3', 480),
        actionId: AlarmEvent.snoozeActionId,
      );
      expect(
        event,
        const AlarmEvent(
          reminderId: '3',
          minutes: 480,
          action: AlarmAction.snooze,
        ),
      );
      expect(AlarmEvent.fromPayload(null), isNull);
    });

    test('"Taken" silences it and records that dose', () async {
      final reminder = await saved();
      final now = DateTime(2026, 11, 29, 8, 3);
      final event = AlarmEvent(reminderId: reminder.id, minutes: 8 * 60);

      await getIt<AnswerAlarmUseCase>().taken(event, now: now);

      expect(fakeScheduler.stopped.single, (reminder.id, 8 * 60));
      final taken = (await getIt<RemindersRepo>().getTakenDoses(now))
          .getOrElse(() => const {});
      expect(taken[reminder.id], {8 * 60});
    });

    test('"Snooze" silences it and rings again in 10 minutes', () async {
      final reminder = await saved();
      final now = DateTime(2026, 11, 29, 8, 3);
      await getIt<AnswerAlarmUseCase>().snooze(
        AlarmEvent(reminderId: reminder.id, minutes: 8 * 60),
        now: now,
      );
      expect(fakeScheduler.stopped, hasLength(1));
      final (snoozed, minutes, at) = fakeScheduler.snoozed.single;
      expect(snoozed.id, reminder.id);
      expect(minutes, 8 * 60);
      expect(at, DateTime(2026, 11, 29, 8, 13));
    });
  });

  group('device scheduling', () {
    setUpAll(tz_data.initializeTimeZones);

    test('the next time is later today, or tomorrow once it has passed', () {
      final cairo = tz.getLocation('Africa/Cairo');
      final morning = tz.TZDateTime(cairo, 2026, 11, 29, 7, 30);
      final next = LocalNotificationsReminderScheduler.nextOccurrence(
        8 * 60,
        morning,
      );
      expect([next.day, next.hour, next.minute], [29, 8, 0]);

      final evening = tz.TZDateTime(cairo, 2026, 11, 29, 8);
      final tomorrow = LocalNotificationsReminderScheduler.nextOccurrence(
        8 * 60,
        evening,
      );
      expect([tomorrow.day, tomorrow.hour], [30, 8]);
    });

    test('keeps the wall-clock time across a daylight saving change', () {
      // New York moved its clocks back on 1 November 2026.
      final newYork = tz.getLocation('America/New_York');
      final before = tz.TZDateTime(newYork, 2026, 10, 31, 9);
      final next = LocalNotificationsReminderScheduler.nextOccurrence(
        8 * 60,
        before,
      );
      expect([next.month, next.day, next.hour], [11, 1, 8]);
      expect(next.timeZoneOffset, const Duration(hours: -5));
    });

    test('every time of every reminder gets its own notification', () {
      final ids = {
        for (final reminder in ['1', '2'])
          for (var index = 0; index < Reminder.maxTimesPerDay; index++)
            LocalNotificationsReminderScheduler.notificationId(reminder, index),
      };
      expect(ids, hasLength(2 * Reminder.maxTimesPerDay));
    });
  });
}
