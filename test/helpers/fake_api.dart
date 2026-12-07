import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:roshita/core/utils/network/api_client.dart';
import 'package:roshita/core/utils/network/token_store.dart';

/// What a handler of [FakeApi] receives.
class FakeRequest {
  FakeRequest({
    required this.method,
    required this.path,
    required this.params,
    required this.query,
    required this.body,
    required this.headers,
  });

  final String method;
  final String path;

  /// The `:name` parts of the route.
  final Map<String, String> params;
  final Map<String, dynamic> query;

  /// The JSON body, decoded.
  final Object? body;
  final Map<String, dynamic> headers;

  Map<String, dynamic> get json =>
      body is Map ? Map<String, dynamic>.from(body! as Map) : const {};

  String? get bearer {
    final value = headers['Authorization'] ?? headers['authorization'];
    return value is String && value.startsWith('Bearer ')
        ? value.substring(7)
        : null;
  }
}

class FakeResponse {
  const FakeResponse(this.status, [this.body]);

  const FakeResponse.ok([Object? body]) : this(200, body);

  const FakeResponse.created([Object? body]) : this(201, body);

  const FakeResponse.noContent() : this(204);

  /// The `{ "error": "..." }` shape the API uses for most refusals.
  FakeResponse.error(int status, String message)
    : this(status, {'error': message});

  final int status;
  final Object? body;
}

typedef FakeHandler = FutureOr<FakeResponse> Function(FakeRequest request);

/// Answers the app's HTTP requests in memory, so tests never reach the real
/// server. Routes are matched in the order they were added, so add specific
/// paths before patterns; a later route for the same method and path replaces
/// the earlier one. A handler that throws answers 500.
class FakeApi implements HttpClientAdapter {
  final requests = <FakeRequest>[];
  final _routes =
      <
        ({
          String method,
          RegExp pattern,
          List<String> names,
          FakeHandler handler,
        })
      >[];

  /// When set, every request fails as if there were no connection.
  var offline = false;

  void on(String method, String route, FakeHandler handler) {
    final names = <String>[];
    final pattern = route.replaceAllMapped(RegExp(r':(\w+)'), (match) {
      names.add(match.group(1)!);
      return '([^/]+)';
    });
    final index = _routes.indexWhere(
      (known) =>
          known.method == method && known.pattern.pattern == '^$pattern\$',
    );
    final entry = (
      method: method,
      pattern: RegExp('^$pattern\$'),
      names: names,
      handler: handler,
    );
    index < 0 ? _routes.add(entry) : _routes[index] = entry;
  }

  /// The requests made to [path], newest last.
  List<FakeRequest> sent(String method, String path) => [
    for (final request in requests)
      if (request.method == method && request.path == path) request,
  ];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    if (offline) {
      throw DioException.connectionError(
        requestOptions: options,
        reason: 'offline',
      );
    }
    final raw = requestStream == null
        ? ''
        : utf8.decode(await requestStream.expand((chunk) => chunk).toList());
    final uri = options.uri;
    final request = FakeRequest(
      method: options.method,
      path: uri.path,
      params: const {},
      query: uri.queryParameters,
      body: raw.isEmpty ? null : jsonDecode(raw),
      headers: options.headers,
    );
    for (final route in _routes) {
      if (route.method != options.method) continue;
      final match = route.pattern.firstMatch(uri.path);
      if (match == null) continue;
      final matched = FakeRequest(
        method: request.method,
        path: request.path,
        params: {
          for (final (index, name) in route.names.indexed)
            name: Uri.decodeComponent(match.group(index + 1)!),
        },
        query: request.query,
        body: request.body,
        headers: request.headers,
      );
      requests.add(matched);
      try {
        return _respond(await route.handler(matched));
      } on Object catch (error) {
        return _respond(FakeResponse.error(500, 'Fake handler failed: $error'));
      }
    }
    requests.add(request);
    return _respond(
      FakeResponse.error(404, 'No fake for ${options.method} ${uri.path}'),
    );
  }

  static ResponseBody _respond(FakeResponse response) =>
      ResponseBody.fromString(
        response.body == null ? '' : jsonEncode(response.body),
        response.status,
        headers: {
          Headers.contentTypeHeader: [Headers.jsonContentType],
        },
      );

  @override
  void close({bool force = false}) {}
}

/// An [ApiClient] that talks to [api] instead of the network.
ApiClient fakeApiClient(FakeApi api, TokenStore tokens) => ApiClient(
  tokenStore: tokens,
  dio: Dio(BaseOptions(baseUrl: 'https://api.test'))..httpClientAdapter = api,
);
