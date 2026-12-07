import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/core/errors/guard.dart';
import 'package:roshita/core/utils/network/token_store.dart';
import 'package:roshita/features/authentication/data/datasource/local/auth_local.dart';
import 'package:roshita/features/authentication/data/datasource/remote/auth_remote.dart';
import 'package:roshita/features/authentication/data/models/app_user_model.dart';
import 'package:roshita/features/authentication/domain/entities/account_session.dart';
import 'package:roshita/features/authentication/domain/entities/app_user.dart';
import 'package:roshita/features/authentication/domain/entities/google_registration.dart';
import 'package:roshita/features/authentication/domain/repos/google_token_source/google_token_source.dart';
import 'package:roshita/features/authentication/domain/entities/auth_failure.dart';
import 'package:roshita/features/authentication/domain/entities/professional_profile.dart';
import 'package:roshita/features/authentication/domain/entities/registration.dart';
import 'package:roshita/features/authentication/domain/repos/auth_repo.dart';
import 'package:roshita/features/onboarding/domain/entities/user_role.dart';

/// Signs in with the Roshita API. The token is kept in [tokens], and the user
/// in [local] when they asked to be remembered. Passwords are never stored.
class AuthRepoImpl implements AuthRepo {
  AuthRepoImpl({
    required this.remote,
    required this.local,
    required this.tokens,
    required Stream<void> sessionExpired,
    this.readPushToken,
    this.google,
  }) {
    _expiry = sessionExpired.listen((_) => _expire());
  }

  final AuthRemote remote;
  final AuthLocal local;
  final TokenStore tokens;

  /// The token this device gets pushes on, told to the server at log out so
  /// that they stop. Null where there are no pushes.
  final Future<String?> Function()? readPushToken;

  /// The person's Google account, for signing in with it. Null where there is
  /// none.
  final GoogleTokenSource? google;

  late final StreamSubscription<void> _expiry;
  final _changes = StreamController<AppUser?>.broadcast();
  AppUserModel? _currentUser;
  var _remembered = false;

  @override
  AppUser? get currentUser => _currentUser;

  @override
  Stream<AppUser?> get userChanges => _changes.stream;

  @override
  Future<void> restoreSession() async {
    final user = local.readSession();
    final token = user == null ? null : await tokens.restore();
    if (user == null || token == null) {
      // Half a session is no session.
      await tokens.clear();
      await local.clearSession();
      return;
    }
    _remembered = true;
    _setUser(user);
  }

  @override
  Future<Either<Failure, AppUser>> refreshUser() => _guard(() async {
    final user = _requireUser();
    final account = await remote.fetchAccount();
    final patientId = user.role == UserRole.patient
        ? await remote.fetchPatientProfileId()
        : user.patientId;
    return _update(
      user.copyWith(
        fullName: account.fullName,
        email: account.email,
        patientId: patientId,
      ),
    );
  });

  @override
  Future<Either<Failure, AppUser>> login({
    required String email,
    required String password,
    required bool rememberMe,
  }) => _guard(() async {
    final result = await remote.login(email: email, password: password);
    return _signIn(result, rememberMe: rememberMe);
  });

  /// Keeps what a log in gave, and the user it is for.
  Future<AppUserModel> _signIn(
    LoginResult result, {
    required bool rememberMe,
  }) async {
    // An administrator logs in again every time the app starts.
    final persist = rememberMe && !result.user.isAdmin;
    await tokens.save(result.token, persist: persist, refresh: result.refresh);
    try {
      var user = result.user;
      if (user.role == UserRole.patient) {
        user = user.copyWith(patientId: await remote.fetchPatientProfileId());
      }
      _remembered = persist;
      persist ? await local.saveSession(user) : await local.clearSession();
      return _setUser(user);
    } catch (_) {
      await tokens.clear();
      rethrow;
    }
  }

  /// A fresh Google ID token, asked for right before it is used.
  Future<String> _googleToken() async {
    final identity = google;
    if (identity == null || !identity.isAvailable) {
      throw const AuthException(AuthError.googleNotConfigured);
    }
    return await identity.idToken() ??
        (throw const AuthException(AuthError.googleCancelled));
  }

  @override
  Future<Either<Failure, AppUser>> loginWithGoogle({
    required bool rememberMe,
  }) => _guard(() async {
    final result = await remote.googleLogin(await _googleToken());
    return _signIn(result, rememberMe: rememberMe);
  });

  @override
  Future<Either<Failure, GoogleRegistration>> registerWithGoogle({
    required UserRole role,
    required bool rememberMe,
  }) => _guard(() async {
    final reply = await remote.googleRegister(
      idToken: await _googleToken(),
      role: role,
    );
    return _registration(reply, rememberMe: rememberMe);
  });

  @override
  Future<Either<Failure, GoogleRegistration>> completeGoogleRegistration({
    required UserRole role,
    required LicenceApplication application,
  }) => _guard(() async {
    final reply = await remote.completeGoogleRegistration(
      idToken: await _googleToken(),
      role: role,
      application: application,
    );
    return _registration(reply, rememberMe: false);
  });

  Future<GoogleRegistration> _registration(
    GoogleRegistrationReply reply, {
    required bool rememberMe,
  }) async {
    final login = reply.login;
    return GoogleRegistration(
      status: reply.status,
      email: reply.email,
      verificationEmailSent: reply.verificationEmailSent,
      message: reply.message,
      user: login == null ? null : await _signIn(login, rememberMe: rememberMe),
    );
  }

  @override
  Future<Either<Failure, GoogleLinkResult>> linkGoogle() =>
      _guard(() async => remote.linkGoogle(await _googleToken()));

  @override
  Future<Either<Failure, Registration>> register({
    required String fullName,
    required String email,
    required String password,
  }) => _guard(
    () => remote.registerPatient(
      fullName: fullName,
      email: email,
      password: password,
    ),
  );

  @override
  Future<Either<Failure, Registration>> registerProfessional({
    required UserRole role,
    required String fullName,
    required String email,
    required String password,
    required LicenceApplication application,
  }) => _guard(
    () => remote.registerProfessional(
      role: role,
      fullName: fullName,
      email: email,
      password: password,
      application: application,
    ),
  );

  @override
  Future<Either<Failure, Unit>> resendVerificationEmail(String email) =>
      _guard(() async {
        await remote.resendVerificationEmail(email);
        return unit;
      });

  @override
  Future<Either<Failure, Unit>> requestPasswordReset(String email) =>
      _guard(() async {
        await remote.requestPasswordReset(email);
        return unit;
      });

  @override
  void setPatientProfileId(String profileId) {
    final user = _currentUser;
    if (user == null || user.patientId == profileId) return;
    // The router reads it straight away to leave the profile setup.
    final updated = _setUser(user.copyWith(patientId: profileId));
    if (_remembered) unawaited(local.saveSession(updated));
  }

  @override
  Future<Either<Failure, AppUser>> updateName(String fullName) =>
      _guard(() async {
        final user = _requireUser();
        final parts = fullName.trim().split(RegExp(r'\s+'));
        final account = await remote.updateName(
          firstName: parts.first,
          lastName: parts.skip(1).join(' '),
        );
        return _update(
          user.copyWith(fullName: account.fullName, email: account.email),
        );
      });

  @override
  Future<Either<Failure, Unit>> changePassword({
    required String currentPassword,
    required String newPassword,
  }) => _guard(() async {
    await remote.changePassword(
      currentPassword: currentPassword,
      newPassword: newPassword,
    );
    // The server has revoked every token, this one included.
    await _endSession();
    return unit;
  });

  @override
  Future<Either<Failure, Unit>> changeEmail({
    required String newEmail,
    required String currentPassword,
  }) => _guard(() async {
    await remote.changeEmail(
      newEmail: newEmail,
      currentPassword: currentPassword,
    );
    return unit;
  });

  @override
  Future<Either<Failure, Unit>> logout() => _guard(() async {
    await _signOutOnServer();
    await _endSession();
    return unit;
  });

  /// Ends this session on the server. Without a connection the person is
  /// still signed out here.
  Future<void> _signOutOnServer() async {
    final grant = tokens.refresh;
    if (grant == null) return;
    try {
      await remote.logout(
        refreshToken: grant.token,
        pushToken: await readPushToken?.call(),
      );
    } on Object {
      // Offline: the session ends on the server when its token expires.
    }
  }

  @override
  Future<Either<Failure, Unit>> logoutAll() => _guard(() async {
    await remote.logoutAll();
    await _endSession();
    return unit;
  });

  @override
  Future<Either<Failure, List<AccountSession>>> getSessions() =>
      _guard(remote.fetchSessions);

  @override
  Future<Either<Failure, Unit>> endSession(String sessionId) =>
      _guard(() async {
        await remote.endSession(sessionId);
        return unit;
      });

  @override
  Future<Either<Failure, Unit>> deleteAccount({
    String? currentPassword,
    bool useGoogle = false,
    Future<void> Function()? onDeleted,
  }) => _guard(() async {
    _requireUser();
    if (!useGoogle && (currentPassword == null || currentPassword.isEmpty)) {
      throw const AuthException(AuthError.emptyCurrentPassword);
    }
    await remote.deleteAccount(
      currentPassword: useGoogle ? null : currentPassword,
      googleIdToken: useGoogle ? await _googleToken() : null,
    );
    try {
      await onDeleted?.call();
    } on Object {
      // The account is gone: clearing the device is a courtesy.
    }
    // The server has ended every session of the account, this one included.
    await _endSession();
    return unit;
  });

  AppUserModel _requireUser() =>
      _currentUser ?? (throw const AuthException(AuthError.accountNotFound));

  Future<AppUserModel> _update(AppUserModel user) async {
    if (_remembered) await local.saveSession(user);
    return _setUser(user);
  }

  AppUserModel _setUser(AppUserModel user) {
    _currentUser = user;
    _changes.add(user);
    return user;
  }

  Future<void> _expire() async {
    if (_currentUser != null) await _endSession();
  }

  Future<void> _endSession() async {
    try {
      // So that the next "Continue with Google" shows the account picker.
      await google?.signOut();
    } on Object {
      // Signing out of Google is a courtesy.
    }
    await tokens.clear();
    await local.clearSession();
    _remembered = false;
    _currentUser = null;
    _changes.add(null);
  }

  Future<void> dispose() async {
    await _expiry.cancel();
    await _changes.close();
  }

  Future<Either<Failure, T>> _guard<T>(Future<T> Function() action) => guard(
    action,
    onError: (error) => error is AuthException
        ? AuthFailure(error.error, serverMessage: error.serverMessage)
        : null,
  );
}
