import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:roshita/core/utils/network/api_config.dart';
import 'package:roshita/core/utils/network/api_exception.dart';
import 'package:roshita/core/utils/network/json_utils.dart';
import 'package:roshita/core/utils/network/token_store.dart';

/// The one way the app talks to the Roshita API.
///
/// It adds the bearer token, turns every error into an [ApiException], and
/// reports through [sessionExpired] when the server stops accepting the token.
/// Bodies are never logged: they hold passwords, tokens and health data.
class ApiClient {
  ApiClient({
    required this.tokenStore,
    Dio? dio,
    String baseUrl = ApiConfig.baseUrl,
  }) : _dio =
           dio ??
           Dio(
             BaseOptions(
               baseUrl: baseUrl,
               connectTimeout: ApiConfig.connectTimeout,
               receiveTimeout: ApiConfig.receiveTimeout,
               contentType: Headers.jsonContentType,
               responseType: ResponseType.json,
               headers: const {'Accept': 'application/json'},
             ),
           );

  final TokenStore tokenStore;
  final Dio _dio;
  final _expired = StreamController<void>.broadcast();
  final _closed = StreamController<ApiException>.broadcast();

  @visibleForTesting
  Dio get dio => _dio;

  /// Fires when a request that carried a token got 401: it expired, or a
  /// password or email change revoked it.
  Stream<void> get sessionExpired => _expired.stream;

  /// Fires when the server refuses to serve this app at all: it is under
  /// maintenance, or wants a newer version.
  Stream<ApiException> get serviceClosed => _closed.stream;

  Future<dynamic> get(
    String path, {
    Map<String, Object?>? query,
    bool auth = true,
    Duration? receiveTimeout,
    CancelToken? cancelToken,
  }) => _send(
    () => _dio.get<dynamic>(
      path,
      queryParameters: _withoutNulls(query),
      options: _options(auth, receiveTimeout: receiveTimeout),
      cancelToken: cancelToken,
    ),
    auth: auth,
  );

  Future<dynamic> post(
    String path, {
    Object? body,
    bool auth = true,
    Duration? receiveTimeout,
  }) => _send(
    () => _dio.post<dynamic>(
      path,
      data: body ?? const <String, Object?>{},
      options: _options(auth, receiveTimeout: receiveTimeout),
    ),
    auth: auth,
  );

  Future<dynamic> put(String path, {Object? body, bool auth = true}) => _send(
    () => _dio.put<dynamic>(
      path,
      data: body ?? const <String, Object?>{},
      options: _options(auth),
    ),
    auth: auth,
  );

  Future<void> delete(String path, {Object? body}) => _send(
    () => _dio.delete<dynamic>(path, data: body, options: _options(true)),
    auth: true,
  );

  Options _options(bool auth, {Duration? receiveTimeout}) {
    final token = auth ? tokenStore.current : null;
    return Options(
      receiveTimeout: receiveTimeout,
      headers: {
        'X-App-Version': ApiConfig.appVersion,
        if (token != null) 'Authorization': 'Bearer ${token.value}',
      },
    );
  }

  Future<dynamic> _send(
    Future<Response<dynamic>> Function() request, {
    required bool auth,
  }) async {
    if (auth && tokenStore.current == null && !await _refresh()) {
      // Nothing to send: the token is missing or already expired, and there
      // is no way to renew it.
      _expired.add(null);
      throw const ApiException(ApiErrorKind.unauthorized, statusCode: 401);
    }
    final sent = tokenStore.current?.value;
    try {
      return (await request()).data;
    } on DioException catch (error) {
      var exception = _toApiException(error);
      // A 401 that names its `code` is about something else, such as a Google
      // token that was refused. An expired or revoked access token has none.
      if (auth &&
          exception.kind == ApiErrorKind.unauthorized &&
          exception.code == null) {
        // Another request may have renewed the token meanwhile: then this one
        // only needs to be sent again with it.
        final renewed =
            tokenStore.current != null && tokenStore.current!.value != sent;
        if (renewed || await _refresh()) {
          try {
            return (await request()).data;
          } on DioException catch (again) {
            exception = _toApiException(again);
          }
        }
        if (exception.kind == ApiErrorKind.unauthorized) _expired.add(null);
      }
      if (exception.kind == ApiErrorKind.updateRequired ||
          exception.code == 'MAINTENANCE_MODE') {
        _closed.add(exception);
      }
      throw exception;
    }
  }

  Future<bool>? _refreshing;

  /// Renews the token with the refresh token. Requests that need it at the
  /// same time share one call, since the server revokes the whole session when
  /// a refresh token is used twice.
  Future<bool> _refresh() =>
      _refreshing ??= _renew().whenComplete(() => _refreshing = null);

  Future<bool> _renew() async {
    final grant = tokenStore.refresh;
    if (grant == null) return false;
    try {
      final response = await _dio.post<dynamic>(
        '/api/Auth/refresh',
        data: {'refreshToken': grant.token},
        options: _options(false),
      );
      final json = Map<String, dynamic>.from(response.data as Map);
      await tokenStore.save(
        AuthToken(json['token'] as String, Json.utc(json['expiresAt'])),
        persist: tokenStore.isPersisted,
        // Both tokens are replaced: the old refresh token no longer works.
        refresh: RefreshGrant(
          token: json['refreshToken'] as String,
          expiresAt: Json.utc(json['refreshTokenExpiresAt']),
          sessionId: grant.sessionId,
        ),
      );
      return true;
    } on DioException catch (error) {
      final status = error.response?.statusCode;
      // Refused: invalid, expired, or the account may no longer sign in.
      if (status == 401 || status == 403) return false;
      // Not answered, or the server failed: the tokens are kept, so the next
      // try can renew, and the person is not signed out for it.
      throw _toApiException(error);
    } on Object {
      return false;
    }
  }

  static ApiException _toApiException(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        return const ApiException(ApiErrorKind.timeout);
      case DioExceptionType.badResponse:
        final response = error.response!;
        final code = response.statusCode ?? 0;
        return ApiException(
          ApiException.kindFor(code),
          statusCode: code,
          messages: ApiException.messagesFrom(response.data),
          code: ApiException.codeFrom(response.data),
        );
      case DioExceptionType.cancel:
      case DioExceptionType.badCertificate:
      case DioExceptionType.connectionError:
      case DioExceptionType.unknown:
        return const ApiException(ApiErrorKind.network);
    }
  }

  static Map<String, Object?>? _withoutNulls(Map<String, Object?>? query) =>
      query == null
      ? null
      : {
          for (final MapEntry(:key, :value) in query.entries)
            if (value != null && value != '') key: value,
        };

  Future<void> close() async {
    await _expired.close();
    _dio.close();
  }
}
