import 'package:flutter_test/flutter_test.dart';
import 'package:roshita/core/utils/network/api_client.dart';
import 'package:roshita/core/utils/network/api_exception.dart';
import 'package:roshita/core/utils/network/token_store.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/core/utils/service_locator.dart';
import 'package:roshita/features/authentication/domain/repos/auth_repo.dart';
import 'package:roshita/features/onboarding/domain/repos/onboarding_repo.dart';

import 'helpers/fake_api.dart';
import 'helpers/sample_backend.dart';
import 'helpers/screen_actions.dart';
import 'helpers/test_app.dart';

String _in(Duration time) => DateTime.now().toUtc().add(time).toIso8601String();

/// What a log in or a refresh answers with, as API reference 1.4 gives it.
Map<String, Object?> _auth({
  String access = 'access-1',
  String refresh = 'refresh-1',
  Duration life = const Duration(hours: 2),
}) => {
  'userId': 'user-patient',
  'fullName': 'Sara Ahmed',
  'email': SampleBackend.patientEmail,
  'roles': ['Patient'],
  'token': access,
  'expiresAt': _in(life),
  'refreshToken': refresh,
  'refreshTokenExpiresAt': _in(const Duration(days: 7)),
  'sessionId': 'session-1',
};

void main() {
  /// The bearer tokens the protected call has been sent with.
  late List<String?> seen;

  /// The refresh tokens the server was given, in order.
  late List<Object?> refreshed;

  /// The access tokens the protected call accepts.
  late Set<String> valid;

  setUp(() async {
    await setUpDependencies();
    SampleBackend.install(fakeApi);
    await getIt<OnboardingRepo>().complete();
    seen = [];
    refreshed = [];
    valid = {'access-1'};
    var renewals = 0;
    fakeApi
      ..on('POST', '/api/Auth/login', (_) => FakeResponse.ok(_auth()))
      ..on('POST', '/api/Auth/refresh', (request) {
        refreshed.add(request.json['refreshToken']);
        renewals++;
        return FakeResponse.ok(
          _auth(
            access: 'access-${renewals + 1}',
            refresh: 'refresh-${renewals + 1}',
          ),
        );
      })
      ..on('GET', '/api/account/me', (request) {
        seen.add(request.bearer);
        if (!valid.contains(request.bearer)) return const FakeResponse(401);
        return FakeResponse.ok({
          'fullName': 'Sara Ahmed',
          'email': SampleBackend.patientEmail,
        });
      })
      ..on('POST', '/api/Auth/logout', (_) => const FakeResponse.noContent())
      ..on(
        'POST',
        '/api/Auth/logout-all',
        (_) => const FakeResponse.noContent(),
      );
  });

  Future<void> logIn() async {
    final result = await getIt<AuthRepo>().login(
      email: SampleBackend.patientEmail,
      password: SampleBackend.password,
      rememberMe: true,
    );
    expect(result.isRight(), isTrue, reason: '$result');
  }

  /// The access token has run out; only the refresh token can renew it.
  Future<void> expire() async {
    final grant = fakeTokens.refresh!;
    await fakeTokens.save(
      AuthToken(
        'access-1',
        DateTime.now().toUtc().subtract(const Duration(minutes: 1)),
      ),
      persist: true,
      refresh: grant,
    );
  }

  ApiClient client() => getIt<ApiClient>();

  group('logging in', () {
    test(
      'names the device, and keeps the refresh token with the session',
      () async {
        await logIn();
        expect(
          fakeApi.sent('POST', '/api/Auth/login').single.json['deviceName'],
          startsWith('Roshita'),
        );
        expect(fakeTokens.current?.value, 'access-1');
        expect(fakeTokens.refresh?.token, 'refresh-1');
        expect(fakeTokens.refresh?.sessionId, 'session-1');
        expect(fakeTokens.isPersisted, isTrue);
      },
    );

    test('still works on a server that gives no refresh token', () async {
      fakeApi.on('POST', '/api/Auth/login', (_) {
        final reply = _auth()
          ..remove('refreshToken')
          ..remove('refreshTokenExpiresAt')
          ..remove('sessionId');
        return FakeResponse.ok(reply);
      });
      await logIn();
      expect(fakeTokens.current?.value, 'access-1');
      expect(fakeTokens.refresh, isNull);
      // An expired token then means logging in again, as before.
      await fakeTokens.save(
        AuthToken(
          'access-1',
          DateTime.now().toUtc().subtract(const Duration(minutes: 1)),
        ),
        persist: true,
      );
      await expectLater(
        client().get('/api/account/me'),
        throwsA(isA<ApiException>()),
      );
      expect(refreshed, isEmpty);
      await Future<void>.delayed(Duration.zero);
      expect(getIt<AuthRepo>().currentUser, isNull);
    });

    test('does not remember the session when it was not asked to', () async {
      await getIt<AuthRepo>().login(
        email: SampleBackend.patientEmail,
        password: SampleBackend.password,
        rememberMe: false,
      );
      expect(fakeTokens.isPersisted, isFalse);
      expect(fakeTokens.refresh, isNotNull);
    });
  });

  group('a token that has run out', () {
    test(
      'is renewed before the request, and both tokens are replaced',
      () async {
        await logIn();
        await expire();
        valid = {'access-2'};

        final answer = await client().get('/api/account/me') as Map;
        expect(answer['fullName'], 'Sara Ahmed');
        expect(refreshed, ['refresh-1']);
        // The request went out only with the new token.
        expect(seen, ['access-2']);
        expect(fakeTokens.current?.value, 'access-2');
        expect(fakeTokens.refresh?.token, 'refresh-2');
        // The session is the same one, and is still remembered.
        expect(fakeTokens.refresh?.sessionId, 'session-1');
        expect(fakeTokens.isPersisted, isTrue);
      },
    );

    test('is renewed with the newest refresh token each time', () async {
      await logIn();
      await expire();
      valid = {'access-2'};
      await client().get('/api/account/me');

      await fakeTokens.save(
        AuthToken(
          'access-2',
          DateTime.now().toUtc().subtract(const Duration(minutes: 1)),
        ),
        persist: true,
        refresh: fakeTokens.refresh,
      );
      valid = {'access-3'};
      await client().get('/api/account/me');
      // Each refresh token is used once: using one twice ends the session.
      expect(refreshed, ['refresh-1', 'refresh-2']);
    });

    test('is renewed once for requests that need it together', () async {
      await logIn();
      await expire();
      valid = {'access-2'};
      final answers = await Future.wait([
        client().get('/api/account/me'),
        client().get('/api/account/me'),
        client().get('/api/account/me'),
      ]);
      expect(answers, hasLength(3));
      expect(refreshed, ['refresh-1']);
      expect(seen, ['access-2', 'access-2', 'access-2']);
    });
  });

  group('a request the server refuses with 401', () {
    test('renews the token and is sent again, once', () async {
      await logIn();
      valid = {'access-2'};
      final answer = await client().get('/api/account/me') as Map;
      expect(answer['email'], SampleBackend.patientEmail);
      expect(seen, ['access-1', 'access-2']);
      expect(refreshed, ['refresh-1']);
    });

    test('ends the session when renewing is refused', () async {
      fakeApi.on(
        'POST',
        '/api/Auth/refresh',
        (_) => FakeResponse.error(
          401,
          'The refresh token is invalid or has expired. Please sign in again.',
        ),
      );
      await logIn();
      valid = {};
      await expectLater(
        client().get('/api/account/me'),
        throwsA(
          isA<ApiException>().having(
            (e) => e.kind,
            'kind',
            ApiErrorKind.unauthorized,
          ),
        ),
      );
      await Future<void>.delayed(Duration.zero);
      expect(getIt<AuthRepo>().currentUser, isNull);
      expect(fakeTokens.refresh, isNull);
    });

    test('is not retried more than once', () async {
      await logIn();
      valid = {};
      await expectLater(
        client().get('/api/account/me'),
        throwsA(isA<ApiException>()),
      );
      // Sent, renewed, sent again: then it gives up.
      expect(seen, ['access-1', 'access-2']);
      expect(refreshed, ['refresh-1']);
    });

    test(
      'that names its code is not an expiry, and keeps the session',
      () async {
        await logIn();
        fakeApi.on(
          'GET',
          '/api/account/me',
          (_) => const FakeResponse(401, {
            'error': 'Google token refused.',
            'code': 'INVALID_GOOGLE_TOKEN',
          }),
        );
        await expectLater(
          client().get('/api/account/me'),
          throwsA(
            isA<ApiException>().having(
              (e) => e.code,
              'code',
              'INVALID_GOOGLE_TOKEN',
            ),
          ),
        );
        expect(refreshed, isEmpty);
        expect(getIt<AuthRepo>().currentUser, isNotNull);
        expect(fakeTokens.refresh, isNotNull);
      },
    );
  });

  test(
    'losing the connection while renewing does not sign anyone out',
    () async {
      await logIn();
      await expire();
      fakeApi.offline = true;
      await expectLater(
        client().get('/api/account/me'),
        throwsA(
          isA<ApiException>().having(
            (e) => e.kind,
            'kind',
            ApiErrorKind.network,
          ),
        ),
      );
      await Future<void>.delayed(Duration.zero);
      expect(getIt<AuthRepo>().currentUser, isNotNull);
      expect(fakeTokens.refresh?.token, 'refresh-1');

      // Back online, the same refresh token still works.
      fakeApi.offline = false;
      valid = {'access-2'};
      await client().get('/api/account/me');
      expect(refreshed, ['refresh-1']);
    },
  );

  group('the remembered session', () {
    test('survives a restart when only the access token ran out', () async {
      final store = InMemoryTokenStore();
      final grant = RefreshGrant(
        token: 'r',
        expiresAt: DateTime.now().toUtc().add(const Duration(days: 3)),
        sessionId: 's',
      );
      await store.save(
        AuthToken(
          'a',
          DateTime.now().toUtc().subtract(const Duration(hours: 1)),
        ),
        persist: true,
        refresh: grant,
      );
      final restored = await store.restore();
      expect(restored?.value, 'a');
      expect(store.current, isNull);
      expect(store.refresh, grant);
    });

    test('ends when the refresh token ran out too', () async {
      final store = InMemoryTokenStore();
      await store.save(
        AuthToken(
          'a',
          DateTime.now().toUtc().subtract(const Duration(hours: 1)),
        ),
        persist: true,
        refresh: RefreshGrant(
          token: 'r',
          expiresAt: DateTime.now().toUtc().subtract(const Duration(days: 1)),
          sessionId: 's',
        ),
      );
      expect(await store.restore(), isNull);
    });

    test('is not remembered without being asked', () async {
      final store = InMemoryTokenStore();
      await store.save(
        AuthToken('a', DateTime.now().toUtc().add(const Duration(hours: 1))),
        persist: false,
        refresh: RefreshGrant(
          token: 'r',
          expiresAt: DateTime.now().toUtc().add(const Duration(days: 1)),
          sessionId: 's',
        ),
      );
      expect(await store.restore(), isNull);
    });
  });

  group('logging out', () {
    test(
      "ends the session on the server, and stops this device's pushes",
      () async {
        await logIn();
        final result = await getIt<AuthRepo>().logout();
        expect(result.isRight(), isTrue);
        final body = fakeApi.sent('POST', '/api/Auth/logout').single.json;
        expect(body, {'refreshToken': 'refresh-1', 'fcmToken': 'device-token'});
        expect(getIt<AuthRepo>().currentUser, isNull);
        expect(fakeTokens.current, isNull);
        expect(fakeTokens.refresh, isNull);
        // The next "Continue with Google" shows the account picker.
        expect(fakeGoogle.signedOut, 1);
      },
    );

    test('sends no push token from a device without one', () async {
      fakePush.token = null;
      await logIn();
      await getIt<AuthRepo>().logout();
      expect(fakeApi.sent('POST', '/api/Auth/logout').single.json, {
        'refreshToken': 'refresh-1',
      });
    });

    test('still signs out when there is no connection', () async {
      await logIn();
      fakeApi.offline = true;
      final result = await getIt<AuthRepo>().logout();
      expect(result.isRight(), isTrue);
      expect(getIt<AuthRepo>().currentUser, isNull);
      expect(fakeTokens.refresh, isNull);
    });

    test('everywhere asks the server, then signs out here', () async {
      await logIn();
      final result = await getIt<AuthRepo>().logoutAll();
      expect(result.isRight(), isTrue);
      expect(
        fakeApi.sent('POST', '/api/Auth/logout-all').single.bearer,
        'access-1',
      );
      expect(getIt<AuthRepo>().currentUser, isNull);
    });

    test(
      'everywhere keeps the session when the server cannot be reached',
      () async {
        await logIn();
        fakeApi.offline = true;
        final result = await getIt<AuthRepo>().logoutAll();
        expect(result.isLeft(), isTrue);
        expect(getIt<AuthRepo>().currentUser, isNotNull);
      },
    );
  });

  group('the sessions of the account', () {
    setUp(() {
      fakeApi.on(
        'GET',
        '/api/Auth/sessions',
        (_) => FakeResponse.ok([
          {
            'sessionId': 'session-1',
            'deviceName': 'Roshita (android)',
            'signedInAt': '2026-12-01T09:00:00',
            'lastRefreshedAt': '2026-12-02T10:00:00',
            'expiresAt': '2026-12-09T10:00:00',
            'isCurrent': true,
          },
          {
            'sessionId': 'session-2',
            'deviceName': null,
            'signedInAt': '2026-11-20T09:00:00',
            'lastRefreshedAt': '2026-11-25T10:00:00',
            'expiresAt': '2026-12-02T10:00:00',
            'isCurrent': false,
          },
        ]),
      );
    });

    test('are listed, the current one marked', () async {
      await logIn();
      final sessions = (await getIt<AuthRepo>().getSessions()).getOrElse(
        () => const [],
      );
      expect([for (final s in sessions) s.id], ['session-1', 'session-2']);
      expect([for (final s in sessions) s.isCurrent], [true, false]);
      expect(sessions.first.deviceName, 'Roshita (android)');
      // A session without a name is shown as unknown, not as "null".
      expect(sessions.last.deviceName, isEmpty);
      expect(sessions.last.lastActiveAt, DateTime.utc(2026, 11, 25, 10));
    });

    test('can be ended one at a time', () async {
      fakeApi.on(
        'DELETE',
        '/api/Auth/sessions/:id',
        (_) => const FakeResponse.noContent(),
      );
      await logIn();
      final result = await getIt<AuthRepo>().endSession('session-2');
      expect(result.isRight(), isTrue);
      expect(
        fakeApi.sent('DELETE', '/api/Auth/sessions/session-2'),
        hasLength(1),
      );
      // Another device's session ending leaves this one signed in.
      expect(getIt<AuthRepo>().currentUser, isNotNull);
    });

    testWidgets('show on a screen of the account settings', (tester) async {
      fakeApi.on(
        'DELETE',
        '/api/Auth/sessions/:id',
        (_) => const FakeResponse.noContent(),
      );
      await tester.runAsync(logIn);
      await openApp(tester, AppRouter.sessionsPath);
      expect(find.text('Active sessions'), findsWidgets);
      expect(find.text('Roshita (android)'), findsOneWidget);
      expect(find.text('Unknown device'), findsOneWidget);
      expect(find.text('This device'), findsOneWidget);
      // Only another device's session can be ended from here.
      expect(find.text('End session'), findsOneWidget);

      await tapText(tester, 'End session');
      expect(find.text('End this session?'), findsOneWidget);
      await tapText(tester, 'End session');
      expect(
        fakeApi.sent('DELETE', '/api/Auth/sessions/session-2'),
        hasLength(1),
      );
    });

    testWidgets('can all be ended, which signs out', (tester) async {
      await tester.runAsync(logIn);
      await openApp(tester, AppRouter.sessionsPath);
      await tapText(tester, 'Sign out of all devices');
      expect(
        find.text('Every device, this one included, will be signed out.'),
        findsOneWidget,
      );
      await tapText(tester, 'Sign out of all devices');
      expect(fakeApi.sent('POST', '/api/Auth/logout-all'), hasLength(1));
      expect(locationOf(tester), AppRouter.loginPath);
    });
  });
}
