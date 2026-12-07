/// The first hour of a day of doses, and the last, when they are spread out.
const _firstMinute = 8 * 60;
const _lastMinute = 20 * 60;

final _asNeeded = RegExp(
  r'as needed|when needed|if needed|\bprn\b|\bsos\b|عند الحاجه|عند الحاجة|حسب الحاجه|حسب الحاجة',
);
final _everyHours = RegExp(
  r'(?:every|each|\bq)\s*(\d{1,2})\s*(?:h|hr|hrs|hour|hours)\b|كل\s*(\d{1,2})\s*ساع',
);
final _numberOfTimes = RegExp(
  r'(\d{1,2})\s*(?:x|×|times?|/)\s*(?:a\s+|per\s+)?(?:day|daily)|(\d{1,2})\s*مرات?',
);
final _words = <(RegExp, int)>[
  (RegExp(r'\bonce\b|one time|\bqd\b|\bod\b|مره واحده|مرة واحدة'), 1),
  (RegExp(r'\btwice\b|two times|\bbid\b|\bbd\b|مرتين'), 2),
  (RegExp(r'\bthrice\b|three times|\btid\b|\btds\b|ثلاث مرات|ثلاثه مرات'), 3),
  (RegExp(r'four times|\bqid\b|\bqds\b|اربع مرات'), 4),
  (RegExp(r'five times|خمس مرات'), 5),
];
final _daily = RegExp(r'\bdaily\b|every day|each day|يوميا|كل يوم');
final _night = RegExp(
  r'bedtime|at night|nightly|every night|before bed|قبل النوم|ليلا',
);
final _morning = RegExp(r'every morning|in the morning|morning|صباحا');
final _evening = RegExp(r'every evening|in the evening|evening|مساء');

/// The times of day that a prescription's [frequency], such as "Every 8
/// hours" or "Twice daily", asks for, in minutes after midnight. They are
/// spread over the waking hours, as a starting point for the patient to change.
/// Empty when the frequency does not say, or the medicine is taken as needed.
List<int> timesFromFrequency(String frequency) {
  final text = _simplify(frequency);
  if (text.isEmpty || _asNeeded.hasMatch(text)) return const [];

  if (_everyHours.firstMatch(text) case final match?) {
    final hours = int.parse(match.group(1) ?? match.group(2)!);
    return _every(hours);
  }
  if (_numberOfTimes.firstMatch(text) case final match?) {
    return _spread(int.parse(match.group(1) ?? match.group(2)!));
  }
  for (final (pattern, count) in _words) {
    if (pattern.hasMatch(text)) return _spread(count);
  }
  if (_night.hasMatch(text)) return const [22 * 60];
  if (_morning.hasMatch(text)) return const [_firstMinute];
  if (_evening.hasMatch(text)) return const [_lastMinute];
  if (_daily.hasMatch(text)) return const [_firstMinute];
  return const [];
}

/// Lower case, with Arabic digits written 0 to 9 and the marks and variants of
/// Arabic letters that vary from writer to writer smoothed out.
String _simplify(String text) {
  final buffer = StringBuffer();
  for (final unit in text.trim().toLowerCase().runes) {
    if (unit >= 0x0660 && unit <= 0x0669) {
      buffer.writeCharCode(0x30 + unit - 0x0660);
    } else if (unit >= 0x06F0 && unit <= 0x06F9) {
      buffer.writeCharCode(0x30 + unit - 0x06F0);
    } else if (unit >= 0x064B && unit <= 0x065F) {
      continue;
    } else if (unit == 0x0623 || unit == 0x0625 || unit == 0x0622) {
      buffer.writeCharCode(0x0627);
    } else if (unit == 0x0649) {
      buffer.writeCharCode(0x064A);
    } else {
      buffer.writeCharCode(unit);
    }
  }
  return buffer.toString().replaceAll(RegExp(r'\s+'), ' ');
}

/// [count] times, evenly from the first minute to the last.
List<int> _spread(int count) {
  if (count < 1 || count > 12) return const [];
  if (count == 1) return const [_firstMinute];
  final step = (_lastMinute - _firstMinute) / (count - 1);
  return [
    for (var i = 0; i < count; i++)
      _firstMinute + ((i * step) / 15).round() * 15,
  ];
}

/// A dose every [hours] hours from the first minute, for the whole day.
List<int> _every(int hours) {
  if (hours < 2 || hours > 24) return const [];
  final times = [
    for (var i = 0; i < 24 ~/ hours; i++)
      (_firstMinute + i * hours * 60) % (24 * 60),
  ]..sort();
  return times;
}
