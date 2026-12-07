import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:roshita/features/notifications/domain/repos/notice_shower/notice_shower.dart';
import 'package:roshita/core/functions/day_of.dart';
import 'package:roshita/features/medication_reminders/data/datasource/local/foreground_alarms.dart';
import 'package:roshita/features/medication_reminders/domain/entities/alarm_event.dart';
import 'package:roshita/features/medication_reminders/domain/entities/reminder.dart';
import 'package:roshita/features/medication_reminders/domain/helpers/follow_ups.dart';
import 'package:roshita/features/medication_reminders/domain/helpers/upcoming_doses.dart';
import 'package:roshita/features/medication_reminders/domain/repos/reminder_scheduler/reminder_scheduler.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

/// The words of reminders, in the app language.
typedef ReminderTexts = ({
  String title,
  String Function(Reminder) body,
  String alarmChannel,
  String notificationChannel,
  String taken,
  String snooze,
});

/// A reminder that rings again once, at [at].
typedef _Snooze = ({Reminder reminder, int minutes, DateTime at});

/// An alarm silenced at [at]. Without [minutes] it was any dose of the
/// reminder.
typedef _Stopped = ({String reminderId, int? minutes, DateTime at});

/// Schedules each reminder time in the device's time zone, so a reminder at
/// 8:00 stays at 8:00 when daylight saving changes. One that applies every
/// day is a daily notification; one for a period has a notification for each
/// of its doses over the next days, which are renewed whenever the app runs.
///
/// A reminder that rings as an alarm uses Android's alarm sound and volume,
/// repeats the sound until it is answered (for up to [ringFor]), shows full
/// screen over the lock screen, and offers "Taken" and "Snooze". iOS has no
/// third-party alarms: there it is a time-sensitive notification with sound.
///
/// While the patient is in the app a reminder is shown by the app instead,
/// and its notification is held back (see [ForegroundAlarms]). Once they leave
/// it, a dose due within a day that nobody answered rings again
/// [followUpCount] times, [followUpEvery] apart, until it is answered. While
/// reminders are paused nothing rings before the day they resume.
///
/// On Android the exact-alarm permission makes reminders arrive on time.
/// Without it they still arrive, but Android may delay them a few minutes.
class LocalNotificationsReminderScheduler
    implements ReminderScheduler, NoticeShower {
  LocalNotificationsReminderScheduler({
    required this.readTexts,
    required this.readAnswered,
    FlutterLocalNotificationsPlugin? plugin,
  }) : _plugin = plugin ?? FlutterLocalNotificationsPlugin() {
    _alarms = ForegroundAlarms(
      readDoses: _dosesAfter,
      hold: _hold,
      ring: _ring,
    );
  }

  /// A new channel ID: Android fixes a channel's sound when it is created.
  static const _alarmChannelId = 'medication_alarms';
  static const _notificationChannelId = 'medication_reminders';

  /// The server's notifications, shown while the app is open. This plugin may
  /// be set up only once, so they go through here too.
  static const _noticeChannelId = 'roshita_notices';
  static const _noticePayload = 'notice';

  /// Above any reminder's notification ID.
  static const _noticeIdBase = 0x40000000;

  /// How long an unanswered alarm keeps ringing.
  static const ringFor = Duration(minutes: 3);

  /// Android's `Notification.FLAG_INSISTENT`: the sound repeats.
  static const _insistent = 4;

  /// Notification IDs of one reminder are `id * _idsPerReminder + index`.
  /// The first indexes are a daily notification for each time of day, then
  /// come the doses of a period, then the follow-ups of a dose that nobody
  /// answered (for each time of day, [followUpCount] of them), and the last is
  /// a snoozed alarm.
  static const _idsPerReminder = 512;
  static const _periodIndex = 16;
  static const _followUpIndex = 192;
  static const _snoozeIndex = 511;

  /// Days of a period scheduled ahead, and the most notifications waiting at
  /// once: iOS keeps no more than 64.
  static const _periodDaysAhead = 14;
  static const _pendingLimit = 60;

  final FlutterLocalNotificationsPlugin _plugin;
  final ReminderTexts Function() readTexts;

  /// The doses of a day the patient has answered, by reminder ID and time of
  /// day in minutes. They are not rung again.
  final Future<Map<String, Set<int>>> Function(DateTime day) readAnswered;
  late final ForegroundAlarms _alarms;
  Future<void>? _ready;
  var _askedForExact = false;
  var _askedForFullScreen = false;

  /// The reminders last scheduled, the day they ring from when they are
  /// paused, and the alarms snoozed since.
  var _reminders = <Reminder>[];
  DateTime? _resumeOn;
  final _snoozes = <_Snooze>[];

  /// The alarms silenced since the app started, which are not rung again.
  final _stopped = <_Stopped>[];

  /// Whether the patient is in the app. It starts in it.
  var _inForeground = true;

  final _events = StreamController<AlarmEvent>.broadcast();

  @override
  Stream<AlarmEvent> get events => _events.stream;

  final _noticeTaps = StreamController<void>.broadcast();

  @override
  Stream<void> get taps => _noticeTaps.stream;

  @override
  Future<void> show({
    required String id,
    required String title,
    required String body,
  }) async {
    try {
      await _initialize();
      await _plugin.show(
        id: _noticeIdBase + ((int.tryParse(id) ?? 0) & 0x0FFFFFFF),
        title: title,
        body: body,
        notificationDetails: const NotificationDetails(
          android: AndroidNotificationDetails(
            _noticeChannelId,
            'Notifications',
            importance: Importance.high,
            priority: Priority.high,
          ),
          iOS: DarwinNotificationDetails(
            presentAlert: true,
            presentBanner: true,
            presentSound: true,
          ),
        ),
        payload: _noticePayload,
      );
    } on Object catch (error) {
      // The inbox has it either way.
      debugPrint('Notification not shown: $error');
    }
  }

  Future<void> _initialize() => _ready ??= () async {
    tz_data.initializeTimeZones();
    try {
      final zone = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(zone.identifier));
    } on Object catch (error) {
      // An unknown zone keeps UTC, which is still right until the clocks
      // change.
      debugPrint('Reminder time zone unavailable: $error');
    }
    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        // Permission is asked when the first reminder is turned on.
        iOS: DarwinInitializationSettings(
          requestAlertPermission: false,
          requestBadgePermission: false,
          requestSoundPermission: false,
        ),
      ),
      // Also called when Android shows the alarm full screen.
      onDidReceiveNotificationResponse: (response) {
        if (response.payload == _noticePayload) {
          _noticeTaps.add(null);
          return;
        }
        final event = AlarmEvent.fromPayload(
          response.payload,
          actionId: response.actionId,
        );
        if (event != null) _events.add(event);
      },
    );
  }();

  /// The alarm that started the app, if one did.
  Future<AlarmEvent?> launchEvent() async {
    await _initialize();
    final details = await _plugin.getNotificationAppLaunchDetails();
    if (!(details?.didNotificationLaunchApp ?? false)) return null;
    final response = details?.notificationResponse;
    return AlarmEvent.fromPayload(
      response?.payload,
      actionId: response?.actionId,
    );
  }

  AndroidFlutterLocalNotificationsPlugin? get _android => _plugin
      .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin
      >();

  @override
  Future<ReminderPermission> requestPermission({bool alarms = false}) async {
    await _initialize();
    final android = _android;
    if (android != null) {
      final allowed = await android.requestNotificationsPermission() ?? true;
      if (!allowed) return ReminderPermission.denied;
      final exact = await _canScheduleExact(android);
      if (alarms && !_askedForFullScreen) {
        // Android 14 and later ask this from a settings screen. Without it
        // the alarm still rings, as a heads-up notification.
        _askedForFullScreen = true;
        await android.requestFullScreenIntentPermission();
      }
      return exact ? ReminderPermission.granted : ReminderPermission.inexact;
    }
    final ios = _plugin
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >();
    if (ios != null) {
      final allowed =
          await ios.requestPermissions(alert: true, badge: true, sound: true) ??
          false;
      return allowed ? ReminderPermission.granted : ReminderPermission.denied;
    }
    return ReminderPermission.granted;
  }

  /// Asks Android 12 and later for exact alarms once. The system answers from
  /// its settings screen, so the result is only known from the next call.
  Future<bool> _canScheduleExact(
    AndroidFlutterLocalNotificationsPlugin android,
  ) async {
    if (await android.canScheduleExactNotifications() ?? true) return true;
    if (!_askedForExact) {
      _askedForExact = true;
      await android.requestExactAlarmsPermission();
    }
    return await android.canScheduleExactNotifications() ?? false;
  }

  @override
  Future<void> scheduleAll(
    List<Reminder> reminders, {
    DateTime? resumeOn,
  }) async {
    await _initialize();
    await _plugin.cancelAll();
    _reminders = reminders;
    _resumeOn = resumeOn;
    _snoozes.clear();
    await _scheduleNotifications();
    _restartClock();
  }

  @override
  Future<void> setInForeground(bool inForeground) async {
    if (_inForeground == inForeground) return;
    _inForeground = inForeground;
    await _initialize();
    if (inForeground) {
      // In the app, the app itself shows what is due: nothing rings again.
      await _cancelFollowUps();
    } else {
      // Back in the background, whatever was held back is scheduled again,
      // with a dose nobody answered ringing again a few times.
      await _scheduleNotifications();
    }
    _restartClock();
  }

  /// The first moment reminders may ring: now, or just before the day a pause
  /// ends.
  DateTime _startAt(DateTime now) {
    final resume = _resumeOn;
    if (resume == null) return now;
    final first = DateTime(
      resume.year,
      resume.month,
      resume.day,
    ).subtract(const Duration(seconds: 1));
    return first.isAfter(now) ? first : now;
  }

  /// Puts every notification of the reminders last given in place. Doing it
  /// again changes nothing, so it also repairs what cancelling a ringing alarm
  /// took away: cancelling one notification cancels its daily repeat as well.
  Future<void> _scheduleNotifications() async {
    final now = tz.TZDateTime.now(tz.local);
    final exact = await _exactAllowed();
    final texts = readTexts();
    var room = _pendingLimit;
    // Nothing rings before a pause ends.
    final from = tz.TZDateTime.from(_startAt(now), tz.local);
    // A dose answered already, even ahead of its time, does not ring today.
    final answeredToday = await readAnswered(dayOf(now));
    bool isAnswered(Reminder reminder, int minutes) =>
        answeredToday[reminder.id]?.contains(minutes) ?? false;
    final endOfToday = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day + 1,
    ).subtract(const Duration(seconds: 1));

    for (final reminder in _reminders) {
      if (!reminder.isScheduled || reminder.period != null) continue;
      for (final (index, minutes) in reminder.times.indexed) {
        room--;
        // Scheduling an ID again replaces what waited under it, so a dose
        // answered ahead of time moves to tomorrow.
        final begin = isAnswered(reminder, minutes) && endOfToday.isAfter(from)
            ? endOfToday
            : from;
        await _plugin.zonedSchedule(
          id: notificationId(reminder.id, index),
          scheduledDate: nextOccurrence(minutes, begin),
          notificationDetails: _details(reminder, texts),
          androidScheduleMode: _mode(reminder, exact: exact),
          title: texts.title,
          body: texts.body(reminder),
          payload: AlarmEvent.payload(reminder.id, minutes),
          matchDateTimeComponents: DateTimeComponents.time,
        );
      }
    }

    final upcoming = <ScheduledDose>[];
    for (final dose in upcomingDoses(
      _reminders.where((reminder) => reminder.period != null),
      from,
      days: _periodDaysAhead,
    )) {
      if (dayOf(dose.at) == dayOf(now) &&
          isAnswered(dose.reminder, dose.minutes)) {
        // Its notification may be waiting from before it was answered.
        await _plugin.cancel(
          id: notificationId(
            dose.reminder.id,
            occurrenceIndex(dose.reminder, dose.at),
          ),
        );
      } else {
        upcoming.add(dose);
      }
    }
    final dated = upcoming.take(room < 0 ? 0 : room).toList();
    room -= dated.length;
    for (final dose in dated) {
      final reminder = dose.reminder;
      await _plugin.zonedSchedule(
        id: notificationId(reminder.id, occurrenceIndex(reminder, dose.at)),
        scheduledDate: _inZone(dose.at),
        notificationDetails: _details(reminder, texts),
        androidScheduleMode: _mode(reminder, exact: exact),
        title: texts.title,
        body: texts.body(reminder),
        payload: AlarmEvent.payload(reminder.id, dose.minutes),
      );
    }

    _snoozes.removeWhere((snooze) => !snooze.at.isAfter(DateTime.now()));
    for (final snooze in List.of(_snoozes)) {
      if (isAnswered(snooze.reminder, snooze.minutes)) {
        // Taken meanwhile: the snoozed alarm must not ring.
        _snoozes.remove(snooze);
        await _plugin.cancel(
          id: notificationId(snooze.reminder.id, _snoozeIndex),
        );
        continue;
      }
      room--;
      await _scheduleSnooze(snooze, texts, exact: exact);
    }

    // In the app nothing rings again, since the app shows what is due.
    if (!_inForeground) {
      await _scheduleFollowUps(now, texts, exact: exact, room: room);
    }
  }

  /// A dose due recently or soon that nobody answered rings again
  /// [followUpCount] times, [followUpEvery] apart, as far as [room] allows.
  /// They are one time notifications, so they are put in place again whenever
  /// the app goes to the background.
  Future<void> _scheduleFollowUps(
    tz.TZDateTime now,
    ReminderTexts texts, {
    required bool exact,
    required int room,
  }) async {
    if (room <= 0) return;
    final doses = upcomingDoses(
      _reminders,
      _startAt(now.subtract(followUpEvery * followUpCount)),
      days: 2,
    );
    // Only what happened until now can have been answered.
    final answered = <DateTime, Map<String, Set<int>>>{};
    for (final dose in doses) {
      final day = dayOf(dose.at);
      if (!day.isAfter(dayOf(now)) && !answered.containsKey(day)) {
        answered[day] = await readAnswered(day);
      }
    }
    bool isAnswered(ScheduledDose dose) =>
        (answered[dayOf(dose.at)]?[dose.reminder.id]?.contains(dose.minutes) ??
            false) ||
        _wasStopped(dose);

    for (final followUp in followUpsOf(
      doses,
      now,
      isAnswered: isAnswered,
    ).take(room)) {
      final reminder = followUp.dose.reminder;
      await _plugin.zonedSchedule(
        id: notificationId(
          reminder.id,
          followUpIndex(reminder, followUp.dose.minutes, followUp.number),
        ),
        scheduledDate: _inZone(followUp.at),
        notificationDetails: _details(reminder, texts),
        androidScheduleMode: _mode(reminder, exact: exact),
        title: texts.title,
        body: texts.body(reminder),
        payload: AlarmEvent.payload(
          reminder.id,
          followUp.dose.minutes,
          ring: '${followUp.number}',
        ),
      );
    }
  }

  /// Whether the alarm of [dose] was silenced since shortly before it was due.
  bool _wasStopped(ScheduledDose dose) {
    final since = dose.at.subtract(const Duration(minutes: 30));
    return _stopped.any(
      (stop) =>
          stop.reminderId == dose.reminder.id &&
          (stop.minutes == null || stop.minutes == dose.minutes) &&
          !stop.at.isBefore(since),
    );
  }

  /// Cancels every follow-up that is waiting.
  Future<void> _cancelFollowUps() async {
    for (final request in await _plugin.pendingNotificationRequests()) {
      final index = request.id % _idsPerReminder;
      if (index >= _followUpIndex &&
          index < _followUpIndex + Reminder.maxTimesPerDay * followUpCount) {
        await _plugin.cancel(id: request.id);
      }
    }
  }

  @override
  Future<void> snooze(Reminder reminder, int minutes, DateTime at) async {
    await _initialize();
    final snooze = (reminder: reminder, minutes: minutes, at: at);
    _snoozes
      ..removeWhere((known) => known.reminder.id == reminder.id)
      ..add(snooze);
    await _scheduleSnooze(snooze, readTexts(), exact: await _exactAllowed());
    _restartClock();
  }

  Future<void> _scheduleSnooze(
    _Snooze snooze,
    ReminderTexts texts, {
    required bool exact,
  }) => _plugin.zonedSchedule(
    id: notificationId(snooze.reminder.id, _snoozeIndex),
    scheduledDate: tz.TZDateTime.from(snooze.at, tz.local),
    notificationDetails: _details(snooze.reminder, texts),
    androidScheduleMode: _mode(snooze.reminder, exact: exact),
    title: texts.title,
    body: texts.body(snooze.reminder),
    payload: AlarmEvent.payload(
      snooze.reminder.id,
      snooze.minutes,
      ring: AlarmEvent.snoozedRing,
    ),
  );

  @override
  Future<void> stop(String reminderId, int? minutes) async {
    await _initialize();
    // Whatever answer was given, that dose does not ring again.
    final moment = DateTime.now();
    _stopped
      ..removeWhere((stop) => moment.difference(stop.at).inDays >= 2)
      ..add((reminderId: reminderId, minutes: minutes, at: moment));
    // The ringing one may be any time of the reminder, or its snooze.
    final active = await _plugin.getActiveNotifications();
    final first = notificationId(reminderId, 0);
    for (final notification in active) {
      final id = notification.id;
      if (id != null && id >= first && id < first + _idsPerReminder) {
        await _plugin.cancel(id: id);
      }
    }
    // Cancelling one also cancelled the daily repeat behind it. And a dose
    // that was answered ahead of its time must not ring today: what waits is
    // put in place again, with that dose moved on.
    await _scheduleNotifications();
  }

  // The app shows a reminder itself while the patient is in it.

  void _restartClock() => _inForeground ? _alarms.start() : _alarms.stop();

  /// The doses after [after] the app should show, soonest first.
  List<ForegroundDose> _dosesAfter(DateTime after) {
    final doses = <ForegroundDose>[
      for (final dose in upcomingDoses(_reminders, _startAt(after)))
        (
          at: dose.at,
          event: AlarmEvent(
            reminderId: dose.reminder.id,
            minutes: dose.minutes,
          ),
          notificationId: notificationId(
            dose.reminder.id,
            dose.reminder.period == null
                ? dose.reminder.times.indexOf(dose.minutes)
                : occurrenceIndex(dose.reminder, dose.at),
          ),
        ),
      for (final snooze in _snoozes)
        if (snooze.at.isAfter(after))
          (
            at: snooze.at,
            event: AlarmEvent(
              reminderId: snooze.reminder.id,
              minutes: snooze.minutes,
              ring: AlarmEvent.snoozedRing,
            ),
            notificationId: notificationId(snooze.reminder.id, _snoozeIndex),
          ),
    ];
    return doses..sort((a, b) => a.at.compareTo(b.at));
  }

  Future<void> _hold(List<ForegroundDose> doses) async {
    for (final dose in doses) {
      await _plugin.cancel(id: dose.notificationId);
    }
  }

  /// Shows the doses that came due in the app, except those answered already,
  /// perhaps ahead of time from the home screen.
  Future<void> _ring(List<ForegroundDose> doses) async {
    final answered = <DateTime, Map<String, Set<int>>>{};
    for (final dose in doses) {
      final day = dayOf(dose.at);
      final known = answered[day] ??= await readAnswered(day);
      if (known[dose.event.reminderId]?.contains(dose.event.minutes) ?? false) {
        continue;
      }
      _events.add(dose.event);
    }
    // What was held back is scheduled for its next day.
    await _scheduleNotifications();
  }

  /// Rings [doses] as the clock does when they come due in the app.
  @visibleForTesting
  Future<void> ring(List<ForegroundDose> doses) => _ring(doses);

  Future<bool> _exactAllowed() async {
    final android = _android;
    return android == null ||
        (await android.canScheduleExactNotifications() ?? false);
  }

  /// An alarm-clock alarm is exact and shown as Android's next alarm.
  static AndroidScheduleMode _mode(Reminder reminder, {required bool exact}) =>
      !exact
      ? AndroidScheduleMode.inexactAllowWhileIdle
      : reminder.ringsAsAlarm
      ? AndroidScheduleMode.alarmClock
      : AndroidScheduleMode.exactAllowWhileIdle;

  static NotificationDetails _details(Reminder reminder, ReminderTexts texts) {
    if (!reminder.ringsAsAlarm) {
      return NotificationDetails(
        android: AndroidNotificationDetails(
          _notificationChannelId,
          texts.notificationChannel,
          importance: Importance.high,
          priority: Priority.high,
          category: AndroidNotificationCategory.reminder,
          actions: _actions(texts),
        ),
        iOS: const DarwinNotificationDetails(),
      );
    }
    return NotificationDetails(
      android: AndroidNotificationDetails(
        _alarmChannelId,
        texts.alarmChannel,
        importance: Importance.max,
        priority: Priority.max,
        category: AndroidNotificationCategory.alarm,
        // Rings at alarm volume, which silent mode does not mute.
        audioAttributesUsage: AudioAttributesUsage.alarm,
        sound: const UriAndroidNotificationSound(
          'content://settings/system/alarm_alert',
        ),
        additionalFlags: Int32List.fromList([_insistent]),
        fullScreenIntent: true,
        ongoing: true,
        autoCancel: false,
        timeoutAfter: ringFor.inMilliseconds,
        visibility: NotificationVisibility.public,
        actions: _actions(texts),
      ),
      iOS: const DarwinNotificationDetails(
        presentSound: true,
        interruptionLevel: InterruptionLevel.timeSensitive,
      ),
    );
  }

  /// Both open the app, which records the answer.
  static List<AndroidNotificationAction> _actions(ReminderTexts texts) => [
    AndroidNotificationAction(
      AlarmEvent.takenActionId,
      texts.taken,
      showsUserInterface: true,
    ),
    AndroidNotificationAction(
      AlarmEvent.snoozeActionId,
      texts.snooze,
      showsUserInterface: true,
    ),
  ];

  @visibleForTesting
  static int notificationId(String reminderId, int index) =>
      (int.tryParse(reminderId) ?? reminderId.hashCode.abs() % 1000000) *
          _idsPerReminder +
      index;

  /// The index of one follow-up of the dose at [minutes] of the day. A dose
  /// has [followUpCount] of them, numbered from 1.
  @visibleForTesting
  static int followUpIndex(Reminder reminder, int minutes, int number) =>
      _followUpIndex +
      reminder.times.indexOf(minutes) * followUpCount +
      (number - 1);

  /// The index of one dose of a reminder with a period. It repeats every
  /// [_periodDaysAhead] days, which is further apart than any two doses
  /// waiting at once.
  @visibleForTesting
  static int occurrenceIndex(Reminder reminder, DateTime at) =>
      _periodIndex +
      (daysBetween(reminder.period!.start, at) % _periodDaysAhead) *
          Reminder.maxTimesPerDay +
      reminder.times.indexOf(at.hour * 60 + at.minute);

  /// [moment] as the clock shows it in the device's zone.
  static tz.TZDateTime _inZone(DateTime moment) => tz.TZDateTime(
    tz.local,
    moment.year,
    moment.month,
    moment.day,
    moment.hour,
    moment.minute,
  );

  /// The next time the clock shows [minutes] after midnight, from [now].
  @visibleForTesting
  static tz.TZDateTime nextOccurrence(int minutes, tz.TZDateTime now) {
    var next = tz.TZDateTime(
      now.location,
      now.year,
      now.month,
      now.day,
      minutes ~/ 60,
      minutes % 60,
    );
    if (!next.isAfter(now)) {
      next = tz.TZDateTime(
        now.location,
        now.year,
        now.month,
        now.day + 1,
        minutes ~/ 60,
        minutes % 60,
      );
    }
    return next;
  }
}
