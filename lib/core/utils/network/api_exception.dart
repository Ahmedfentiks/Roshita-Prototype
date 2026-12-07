/// What kind of problem a request ran into.
enum ApiErrorKind {
  network,
  timeout,
  badRequest,
  unauthorized,
  forbidden,
  notFound,
  conflict,
  tooManyRequests,
  serviceUnavailable,

  /// The server no longer accepts this version of the app.
  updateRequired,
  server,
  unknown,
}

/// Thrown by the API client. Repositories turn it into a `ServerFailure`.
class ApiException implements Exception {
  const ApiException(
    this.kind, {
    this.statusCode,
    this.messages = const [],
    this.code,
  });

  final ApiErrorKind kind;
  final int? statusCode;

  /// The server's own name for the problem, such as `PENDING_APPROVAL`, when
  /// it gave one. The words in [messages] can change; this does not.
  final String? code;

  /// What the server said, in English. Empty when it said nothing.
  final List<String> messages;

  /// Every message the server sent, one per line.
  String get message => messages.join('\n');

  static ApiErrorKind kindFor(int statusCode) => switch (statusCode) {
    400 => ApiErrorKind.badRequest,
    401 => ApiErrorKind.unauthorized,
    403 => ApiErrorKind.forbidden,
    404 => ApiErrorKind.notFound,
    409 => ApiErrorKind.conflict,
    426 => ApiErrorKind.updateRequired,
    429 => ApiErrorKind.tooManyRequests,
    502 || 503 || 504 => ApiErrorKind.serviceUnavailable,
    >= 500 => ApiErrorKind.server,
    _ => ApiErrorKind.unknown,
  };

  /// Reads the three error shapes the API uses: `{ "error": "..." }`,
  /// `{ "errors": [...] }` and ASP.NET Core's `{ "errors": { field: [...] } }`.
  static List<String> messagesFrom(Object? data) {
    if (data is! Map) return const [];
    final error = data['error'];
    if (error is String && error.isNotEmpty) return [error];
    final errors = data['errors'];
    if (errors is List) return errors.whereType<String>().toList();
    if (errors is Map) {
      return [
        for (final value in errors.values)
          if (value is List)
            ...value.whereType<String>()
          else if (value is String)
            value,
      ];
    }
    final title = data['title'];
    return title is String ? [title] : const [];
  }

  /// The `code` of an error body, if it has one.
  static String? codeFrom(Object? data) {
    if (data is! Map) return null;
    final code = data['code'];
    return code is String && code.isNotEmpty ? code : null;
  }

  @override
  String toString() => 'ApiException($kind, $statusCode, $messages)';
}
