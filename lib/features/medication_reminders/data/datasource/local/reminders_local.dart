import 'package:roshita/core/functions/day_of.dart';
import 'package:roshita/core/utils/network/json_utils.dart';
import 'package:roshita/core/utils/storage/key_value_store.dart';
import 'package:roshita/features/medication_reminders/domain/entities/reminder.dart';
import 'package:roshita/features/medication_reminders/domain/entities/reminder_pause.dart';
import 'package:roshita/features/medication_reminders/domain/entities/taken_dose.dart';

/// Keeps each account's reminders, and the doses marked as taken, on the
/// device. The Hive box is not encrypted.
class RemindersLocal {
  const RemindersLocal({required this.keyValueStore, required this.readOwner});

  /// Doses older than this are forgotten.
  static const keptDays = 7;

  final KeyValueStore keyValueStore;

  /// The signed in account, which the reminders belong to. Empty when nobody
  /// is signed in.
  final String Function() readOwner;

  String get _remindersKey => 'reminders.${_requireOwner()}';
  String get _takenKey => 'reminders.${_requireOwner()}.taken';
  String get _lastKey => 'reminders.${_requireOwner()}.last';
  String get _skippedKey => 'reminders.${_requireOwner()}.skipped';
  String get _pauseKey => 'reminders.${_requireOwner()}.pause';
  String get _launchKey => 'reminders.${_requireOwner()}.launch';

  List<Reminder> read() {
    final saved = keyValueStore.read(_remindersKey);
    if (saved is! Map) return const [];
    return [
      for (final item in (saved['items'] as List?) ?? const [])
        if (item is Map) _fromJson(item),
    ];
  }

  Future<Reminder> save(Reminder reminder) async {
    final saved = keyValueStore.read(_remindersKey);
    var nextId = saved is Map ? (saved['nextId'] as int? ?? 1) : 1;
    final reminders = read();
    final stored = reminder.id.isEmpty
        ? reminder.copyWith(id: '${nextId++}')
        : reminder;
    final index = reminders.indexWhere((known) => known.id == stored.id);
    if (reminder.id.isNotEmpty && index < 0) {
      throw StateError('Unknown reminder ${reminder.id}');
    }
    final updated = [...reminders];
    index < 0 ? updated.add(stored) : updated[index] = stored;
    await _write(updated, nextId);
    return stored;
  }

  Future<void> delete(String id) async {
    final saved = keyValueStore.read(_remindersKey);
    final nextId = saved is Map ? (saved['nextId'] as int? ?? 1) : 1;
    await _write([
      for (final reminder in read())
        if (reminder.id != id) reminder,
    ], nextId);
  }

  Map<String, Set<int>> readTaken(DateTime day) => _readDoses(_takenKey, day);

  /// The doses left out on purpose, in the same form as [readTaken].
  Map<String, Set<int>> readSkipped(DateTime day) =>
      _readDoses(_skippedKey, day);

  Map<String, Set<int>> _readDoses(String storageKey, DateTime day) {
    final saved = keyValueStore.read(storageKey);
    final forDay = saved is Map ? saved[Json.formatDate(day)] : null;
    if (forDay is! Map) return const {};
    return {
      for (final MapEntry(:key, :value) in forDay.entries)
        '$key': {...((value as List?) ?? const []).whereType<int>()},
    };
  }

  /// The latest dose marked as taken, with the name it had at the time.
  TakenDose? readLastTaken() {
    final saved = keyValueStore.read(_lastKey);
    if (saved is! Map) return null;
    final at = DateTime.tryParse('${saved['at']}');
    if (at == null) return null;
    return TakenDose(
      reminderId: '${saved['reminderId']}',
      medication: saved['medication'] as String? ?? '',
      dose: saved['dose'] as String? ?? '',
      takenAt: at.toLocal(),
    );
  }

  Future<void> markTaken(
    String reminderId,
    DateTime doseAt, {
    DateTime? at,
  }) async {
    await _rememberLast(reminderId, at ?? DateTime.now());
    await _markDose(_takenKey, reminderId, doseAt);
  }

  Future<void> markSkipped(String reminderId, DateTime doseAt) =>
      _markDose(_skippedKey, reminderId, doseAt);

  /// The day reminders ring again, if they are paused. A day that has passed
  /// is no pause, which is how they resume by themselves.
  ReminderPause readPause() {
    final saved = DateTime.tryParse('${keyValueStore.read(_pauseKey)}');
    return ReminderPause(resumeOn: saved == null ? null : dayOf(saved));
  }

  /// Remembers that the alarm named [key] started the app. Says whether it is
  /// the first time, since the phone can start the app with the same alarm
  /// again whenever the app is opened afterwards.
  Future<bool> claimLaunch(String key) async {
    if (keyValueStore.read(_launchKey) == key) return false;
    await keyValueStore.write(_launchKey, key);
    return true;
  }

  Future<void> writePause(ReminderPause pause) {
    final resumeOn = pause.resumeOn;
    return resumeOn == null
        ? keyValueStore.delete(_pauseKey)
        : keyValueStore.write(_pauseKey, Json.formatDate(resumeOn));
  }

  Future<void> _markDose(
    String storageKey,
    String reminderId,
    DateTime doseAt,
  ) async {
    final saved = keyValueStore.read(storageKey);
    final today = DateTime(doseAt.year, doseAt.month, doseAt.day);
    final oldest = today.subtract(const Duration(days: keptDays));
    final all = <String, Map<String, List<int>>>{
      if (saved is Map)
        for (final MapEntry(:key, :value) in saved.entries)
          if (value is Map &&
              !(DateTime.tryParse('$key')?.isBefore(oldest) ?? true))
            '$key': {
              for (final MapEntry(key: id, value: minutes) in value.entries)
                '$id': [...((minutes as List?) ?? const []).whereType<int>()],
            },
    };
    final day = all.putIfAbsent(Json.formatDate(today), () => {});
    final minutes = day.putIfAbsent(reminderId, () => []);
    final minute = doseAt.hour * 60 + doseAt.minute;
    if (!minutes.contains(minute)) minutes.add(minute);
    await keyValueStore.write(storageKey, all);
  }

  /// Only a later one replaces it, and only for a reminder that still exists.
  Future<void> _rememberLast(String reminderId, DateTime takenAt) async {
    final reminder = read()
        .where((known) => known.id == reminderId)
        .firstOrNull;
    if (reminder == null) return;
    final last = readLastTaken();
    if (last != null && !takenAt.isAfter(last.takenAt)) return;
    await keyValueStore.write(_lastKey, {
      'reminderId': reminderId,
      'medication': reminder.medication,
      'dose': reminder.dose,
      'at': takenAt.toUtc().toIso8601String(),
    });
  }

  Future<void> _write(List<Reminder> reminders, int nextId) =>
      keyValueStore.write(_remindersKey, {
        'nextId': nextId,
        'items': [for (final reminder in reminders) _toJson(reminder)],
      });

  String _requireOwner() {
    final owner = readOwner();
    if (owner.isEmpty) throw StateError('Nobody is signed in');
    return owner;
  }

  static Map<String, Object?> _toJson(Reminder reminder) => {
    'id': reminder.id,
    'medication': reminder.medication,
    'dose': reminder.dose,
    'times': reminder.times,
    'enabled': reminder.enabled,
    'medicationId': reminder.medicationId,
    'ringsAsAlarm': reminder.ringsAsAlarm,
    'periodStart': reminder.period == null
        ? null
        : Json.formatDate(reminder.period!.start),
    'periodEnd': reminder.period == null
        ? null
        : Json.formatDate(reminder.period!.end),
  };

  static Reminder _fromJson(Map<dynamic, dynamic> json) => Reminder(
    id: json['id'] as String,
    medication: json['medication'] as String,
    dose: json['dose'] as String? ?? '',
    times: [...((json['times'] as List?) ?? const []).whereType<int>()],
    enabled: json['enabled'] as bool? ?? true,
    medicationId: json['medicationId'] as String?,
    ringsAsAlarm: json['ringsAsAlarm'] as bool? ?? true,
    period: _periodOf(json['periodStart'], json['periodEnd']),
  );

  /// A period needs both its days: half of one is read as every day.
  static ReminderPeriod? _periodOf(Object? start, Object? end) {
    final first = DateTime.tryParse('$start');
    final last = DateTime.tryParse('$end');
    return first == null || last == null
        ? null
        : ReminderPeriod(start: dayOf(first), end: dayOf(last));
  }
}
