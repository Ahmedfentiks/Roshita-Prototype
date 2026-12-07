/// Helpers for the API's JSON.
///
/// Dates read from the database come without a time zone, such as
/// `2026-11-16T16:04:39.5301714`, although they are UTC. `DateTime.parse`
/// would read them as local time.
abstract class Json {
  static final _zone = RegExp(r'(Z|[+-]\d{2}:\d{2})$');

  static DateTime utc(Object? value) {
    final text = value! as String;
    return DateTime.parse(_zone.hasMatch(text) ? text : '${text}Z');
  }

  static DateTime? utcOrNull(Object? value) =>
      value == null ? null : utc(value);

  /// A calendar date such as a date of birth, kept as the same day wherever
  /// the device is.
  static DateTime date(Object? value) {
    final parsed = DateTime.parse(value! as String);
    return DateTime(parsed.year, parsed.month, parsed.day);
  }

  static DateTime? dateOrNull(Object? value) =>
      value == null ? null : date(value);

  /// A calendar date for a request, such as `1990-05-14`.
  static String formatDate(DateTime date) =>
      '${date.year.toString().padLeft(4, '0')}-'
      '${date.month.toString().padLeft(2, '0')}-'
      '${date.day.toString().padLeft(2, '0')}';

  static Map<String, dynamic> map(Object? value) =>
      Map<String, dynamic>.from(value! as Map);

  static List<Map<String, dynamic>> list(Object? value) => [
    for (final item in (value as List?) ?? const []) map(item),
  ];

  static List<String> strings(Object? value) =>
      ((value as List?) ?? const []).whereType<String>().toList();

  static double? toDouble(Object? value) => (value as num?)?.toDouble();

  /// An integer ID as the string the app's entities use.
  static String id(Object? value) => '${value!}';
}
