import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:roshita/features/medication_reminders/data/datasource/local/local_notifications_scheduler.dart';
import 'package:timezone/timezone.dart' as tz;

/// The words of reminders in tests.
final ReminderTexts fakeReminderTexts = (
  title: 'Medication reminder',
  body: (reminder) => reminder.medication,
  alarmChannel: 'Alarms',
  notificationChannel: 'Reminders',
  taken: 'Taken',
  snooze: 'Snooze',
);

/// Makes the scheduler's clock agree with the device's, as on a phone.
void useDeviceTimeZone() {
  tz.setLocalLocation(
    tz.Location('Device', [tz.minTime], [0], [
      tz.TimeZone(
        DateTime.now().timeZoneOffset,
        isDst: false,
        abbreviation: 'DEV',
      ),
    ]),
  );
}

/// A notification that was scheduled on the fake device.
typedef FakeNotification = ({
  int id,
  tz.TZDateTime at,
  String? payload,
  DateTimeComponents? repeats,
});

/// Records what the scheduler asks the notification plugin to do, so that its
/// choices can be checked without a device.
class FakeNotificationsPlugin implements FlutterLocalNotificationsPlugin {
  /// What is waiting to be shown, by ID.
  final waiting = <int, FakeNotification>{};

  /// Every ID cancelled one at a time, in order.
  final cancelled = <int>[];

  /// Every ID scheduled, in order. An ID used twice replaces what waited.
  final log = <int>[];

  @override
  Future<bool?> initialize({
    required InitializationSettings settings,
    DidReceiveNotificationResponseCallback? onDidReceiveNotificationResponse,
    DidReceiveBackgroundNotificationResponseCallback?
    onDidReceiveBackgroundNotificationResponse,
  }) async => true;

  @override
  Future<void> zonedSchedule({
    required int id,
    required tz.TZDateTime scheduledDate,
    required NotificationDetails notificationDetails,
    required AndroidScheduleMode androidScheduleMode,
    String? title,
    String? body,
    String? payload,
    DateTimeComponents? matchDateTimeComponents,
  }) async {
    log.add(id);
    waiting[id] = (
      id: id,
      at: scheduledDate,
      payload: payload,
      repeats: matchDateTimeComponents,
    );
  }

  @override
  Future<void> cancel({required int id, String? tag}) async {
    cancelled.add(id);
    waiting.remove(id);
  }

  @override
  Future<void> cancelAll() async => waiting.clear();

  @override
  Future<List<PendingNotificationRequest>>
  pendingNotificationRequests() async => [
    for (final notification in waiting.values)
      PendingNotificationRequest(
        notification.id,
        null,
        null,
        notification.payload,
      ),
  ];

  @override
  Future<List<ActiveNotification>> getActiveNotifications() async => const [];

  @override
  T? resolvePlatformSpecificImplementation<
    T extends FlutterLocalNotificationsPlatform
  >() => null;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
