import 'package:equatable/equatable.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// The JWT the API gave at log in.
class AuthToken extends Equatable {
  const AuthToken(this.value, this.expiresAt);

  final String value;

  /// UTC. The server allows no clock skew, so the token stops working the
  /// second this passes.
  final DateTime expiresAt;

  bool isExpiredAt(DateTime now) => !now.toUtc().isBefore(expiresAt.toUtc());

  @override
  List<Object?> get props => [value, expiresAt];
}

/// What the API gave to get a new [AuthToken] without logging in again: a
/// refresh token, which works once and is replaced each time it is used.
class RefreshGrant extends Equatable {
  const RefreshGrant({
    required this.token,
    required this.expiresAt,
    required this.sessionId,
  });

  final String token;

  /// UTC. Seven days after it was issued.
  final DateTime expiresAt;

  /// The sign in this belongs to, which stays the same across refreshes.
  final String sessionId;

  bool isExpiredAt(DateTime now) => !now.toUtc().isBefore(expiresAt.toUtc());

  @override
  List<Object?> get props => [token, expiresAt, sessionId];
}

/// Holds the token in memory, and on the device when the user asked to be
/// remembered. Without a refresh grant an expired token means logging in
/// again.
abstract class TokenStore {
  /// The token in use, if it has not expired.
  AuthToken? get current;

  /// What can renew the token, when the server gave it and it has not expired.
  RefreshGrant? get refresh;

  /// Whether the session is kept on the device.
  bool get isPersisted;

  Future<void> save(
    AuthToken token, {
    required bool persist,
    RefreshGrant? refresh,
  });

  /// Reads a remembered session after the app starts. Gives back its token,
  /// which may have expired when a refresh grant can renew it. One that cannot
  /// be used is removed.
  Future<AuthToken?> restore();

  Future<void> clear();
}

/// Keeps the remembered session in the Keychain on iOS and in Keystore-backed
/// storage on Android.
class SecureTokenStore implements TokenStore {
  SecureTokenStore({FlutterSecureStorage? storage})
    : _storage = storage ?? const FlutterSecureStorage();

  static const _tokenKey = 'auth.token';
  static const _expiresKey = 'auth.token_expires_at';
  static const _refreshKey = 'auth.refresh_token';
  static const _refreshExpiresKey = 'auth.refresh_expires_at';
  static const _sessionKey = 'auth.session_id';

  final FlutterSecureStorage _storage;
  AuthToken? _token;
  RefreshGrant? _grant;
  var _persisted = false;

  @override
  AuthToken? get current {
    final token = _token;
    return token == null || token.isExpiredAt(DateTime.now()) ? null : token;
  }

  @override
  RefreshGrant? get refresh {
    final grant = _grant;
    return grant == null || grant.isExpiredAt(DateTime.now()) ? null : grant;
  }

  @override
  bool get isPersisted => _persisted;

  @override
  Future<void> save(
    AuthToken token, {
    required bool persist,
    RefreshGrant? refresh,
  }) async {
    _token = token;
    _grant = refresh;
    _persisted = persist;
    if (!persist) return _deleteSaved();
    await _storage.write(key: _tokenKey, value: token.value);
    await _storage.write(
      key: _expiresKey,
      value: token.expiresAt.toUtc().toIso8601String(),
    );
    if (refresh == null) {
      await _deleteRefresh();
      return;
    }
    await _storage.write(key: _refreshKey, value: refresh.token);
    await _storage.write(
      key: _refreshExpiresKey,
      value: refresh.expiresAt.toUtc().toIso8601String(),
    );
    await _storage.write(key: _sessionKey, value: refresh.sessionId);
  }

  @override
  Future<AuthToken?> restore() async {
    try {
      return await _restore();
    } on Object {
      // Keystore data that cannot be read, such as after a restored backup,
      // must not stop the app from starting: the user logs in again.
      try {
        await clear();
      } on Object {
        // Nothing more can be done with a keystore that does not answer.
      }
      return null;
    }
  }

  Future<AuthToken?> _restore() async {
    final value = await _storage.read(key: _tokenKey);
    final expires = DateTime.tryParse(
      await _storage.read(key: _expiresKey) ?? '',
    );
    if (value == null || expires == null) return null;
    final token = AuthToken(value, expires);
    final refreshToken = await _storage.read(key: _refreshKey);
    final refreshExpires = DateTime.tryParse(
      await _storage.read(key: _refreshExpiresKey) ?? '',
    );
    final sessionId = await _storage.read(key: _sessionKey);
    final grant = refreshToken == null || refreshExpires == null
        ? null
        : RefreshGrant(
            token: refreshToken,
            expiresAt: refreshExpires,
            sessionId: sessionId ?? '',
          );
    final canRenew = grant != null && !grant.isExpiredAt(DateTime.now());
    if (token.isExpiredAt(DateTime.now()) && !canRenew) {
      await clear();
      return null;
    }
    _persisted = true;
    _grant = canRenew ? grant : null;
    return _token = token;
  }

  @override
  Future<void> clear() async {
    _token = null;
    _grant = null;
    _persisted = false;
    await _deleteSaved();
  }

  Future<void> _deleteSaved() async {
    await _storage.delete(key: _tokenKey);
    await _storage.delete(key: _expiresKey);
    await _deleteRefresh();
  }

  Future<void> _deleteRefresh() async {
    await _storage.delete(key: _refreshKey);
    await _storage.delete(key: _refreshExpiresKey);
    await _storage.delete(key: _sessionKey);
  }
}

/// For tests, and for anything that must not touch the device's storage.
class InMemoryTokenStore implements TokenStore {
  AuthToken? _token;
  RefreshGrant? _grant;
  AuthToken? _saved;
  RefreshGrant? _savedGrant;

  @override
  AuthToken? get current {
    final token = _token;
    return token == null || token.isExpiredAt(DateTime.now()) ? null : token;
  }

  @override
  RefreshGrant? get refresh {
    final grant = _grant;
    return grant == null || grant.isExpiredAt(DateTime.now()) ? null : grant;
  }

  @override
  bool get isPersisted => _saved != null;

  @override
  Future<void> save(
    AuthToken token, {
    required bool persist,
    RefreshGrant? refresh,
  }) async {
    _token = token;
    _grant = refresh;
    _saved = persist ? token : null;
    _savedGrant = persist ? refresh : null;
  }

  @override
  Future<AuthToken?> restore() async {
    final saved = _saved;
    final grant = _savedGrant;
    final canRenew = grant != null && !grant.isExpiredAt(DateTime.now());
    if (saved == null || (saved.isExpiredAt(DateTime.now()) && !canRenew)) {
      return null;
    }
    _grant = canRenew ? grant : null;
    return _token = saved;
  }

  @override
  Future<void> clear() async => _token = _grant = _saved = _savedGrant = null;
}
