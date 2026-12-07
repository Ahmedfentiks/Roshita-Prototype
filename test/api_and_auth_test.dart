import 'package:flutter_test/flutter_test.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/core/utils/network/api_client.dart';
import 'package:roshita/core/utils/network/api_exception.dart';
import 'package:roshita/core/utils/network/json_utils.dart';
import 'package:roshita/core/utils/network/token_store.dart';
import 'package:roshita/core/utils/service_locator.dart';
import 'package:roshita/core/utils/validators.dart';
import 'package:roshita/features/authentication/data/datasource/local/auth_local.dart';
import 'package:roshita/features/authentication/data/repos/auth_repo_impl.dart';
import 'package:roshita/features/authentication/domain/entities/auth_failure.dart';
import 'package:roshita/features/authentication/domain/entities/professional_profile.dart';
import 'package:roshita/features/authentication/domain/entities/registration.dart';
import 'package:roshita/features/authentication/domain/repos/auth_repo.dart';
import 'package:roshita/features/authentication/domain/usecases/login_use_case.dart';
import 'package:roshita/features/authentication/domain/usecases/register_professional_use_case.dart';
import 'package:roshita/features/authentication/domain/usecases/register_use_case.dart';
import 'package:roshita/features/authentication/domain/usecases/update_account_use_case.dart';
import 'package:roshita/features/onboarding/domain/entities/user_role.dart';

import 'helpers/fake_api.dart';
import 'helpers/sample_backend.dart';
import 'helpers/test_app.dart';

void main() {
  group('JSON', () {
    test('database dates without a zone are read as UTC', () {
      final date = Json.utc('2026-11-16T16:04:39.5301714');
      expect(date.isUtc, isTrue);
      expect(date.hour, 16);
      expect(Json.utc('2026-11-29T14:30:00.000Z').isUtc, isTrue);
      expect(Json.utc('2026-11-29T14:30:00+02:00').toUtc().hour, 12);
    });

    test('calendar dates stay on their day', () {
      final birthday = Json.date('1990-05-14T00:00:00');
      expect([birthday.year, birthday.month, birthday.day], [1990, 5, 14]);
      expect(Json.formatDate(DateTime(2026, 3, 7)), '2026-03-07');
    });
  });

  group('API client', () {
    late FakeApi api;
    late InMemoryTokenStore tokens;
    late ApiClient client;

    setUp(() {
      api = FakeApi();
      tokens = InMemoryTokenStore();
      client = fakeApiClient(api, tokens);
    });

    Future<ApiException> failure(Future<Object?> request) async {
      try {
        await request;
      } on ApiException catch (error) {
        return error;
      }
      fail('The request should have failed');
    }

    test('reads the three error shapes', () async {
      api
        ..on('POST', '/one', (_) => FakeResponse.error(400, 'Bad thing.'))
        ..on(
          'POST',
          '/many',
          (_) => const FakeResponse(400, {
            'errors': ['First.', 'Second.'],
          }),
        )
        ..on(
          'POST',
          '/problem',
          (_) => const FakeResponse(400, {
            'title': 'One or more validation errors occurred.',
            'errors': {
              r'$.dateOfBirth': ['The date is invalid.'],
            },
          }),
        );

      expect((await failure(client.post('/one', auth: false))).messages, [
        'Bad thing.',
      ]);
      expect((await failure(client.post('/many', auth: false))).messages, [
        'First.',
        'Second.',
      ]);
      final problem = await failure(client.post('/problem', auth: false));
      expect(problem.kind, ApiErrorKind.badRequest);
      expect(problem.messages, ['The date is invalid.']);
    });

    test('maps status codes to kinds', () async {
      for (final (status, kind) in [
        (403, ApiErrorKind.forbidden),
        (404, ApiErrorKind.notFound),
        (409, ApiErrorKind.conflict),
        (429, ApiErrorKind.tooManyRequests),
        (503, ApiErrorKind.serviceUnavailable),
        (500, ApiErrorKind.server),
      ]) {
        api.on('GET', '/status', (_) => FakeResponse(status));
        expect((await failure(client.get('/status', auth: false))).kind, kind);
      }
    });

    test('no connection is a network error', () async {
      api.offline = true;
      expect(
        (await failure(client.get('/anything', auth: false))).kind,
        ApiErrorKind.network,
      );
    });

    test('sends the token, and reports when the server refuses it', () async {
      await tokens.save(
        AuthToken('abc', DateTime.now().add(const Duration(hours: 1))),
        persist: false,
      );
      api.on('GET', '/mine', (request) {
        return request.bearer == 'abc'
            ? const FakeResponse.ok({'ok': true})
            : const FakeResponse(401);
      });
      expect(await client.get('/mine'), {'ok': true});

      var expired = 0;
      client.sessionExpired.listen((_) => expired++);
      api.on('GET', '/mine', (_) => const FakeResponse(401));
      expect(
        (await failure(client.get('/mine'))).kind,
        ApiErrorKind.unauthorized,
      );
      await Future<void>.delayed(Duration.zero);
      expect(expired, 1);
    });

    test('an expired token is not sent at all', () async {
      await tokens.save(
        AuthToken('old', DateTime.now().subtract(const Duration(seconds: 1))),
        persist: false,
      );
      expect(tokens.current, isNull);
      expect(
        (await failure(client.get('/mine'))).kind,
        ApiErrorKind.unauthorized,
      );
      expect(api.requests, isEmpty);
    });
  });

  group('password rules', () {
    test('match the server', () {
      expect(Validators.isStrongPassword('Str0ngPass!'), isTrue);
      expect(Validators.isStrongPassword('str0ngpass!'), isFalse);
      expect(Validators.isStrongPassword('Strongpass!'), isFalse);
      expect(Validators.isStrongPassword('Str0ngPass'), isFalse);
      expect(Validators.isStrongPassword('S0p!'), isFalse);
    });
  });

  group('signing in', () {
    setUp(() async {
      await setUpDependencies();
      SampleBackend.install(fakeApi);
    });

    test('a patient gets a session with their profile ID', () async {
      final result = await getIt<LoginUseCase>()(
        email: ' ${SampleBackend.patientEmail} ',
        password: SampleBackend.password,
        rememberMe: true,
      );
      final user = result.getOrElse(() => fail('$result'));
      expect(user.role, UserRole.patient);
      expect(user.patientId, SampleBackend.patientGuid);
      expect(user.hasProfile, isTrue);
      expect(fakeTokens.current?.value, 'token-${SampleBackend.patientEmail}');
    });

    test('a remembered session comes back after a restart', () async {
      await SampleBackend.signIn(SampleBackend.patientEmail);

      // A new repository over the same device storage, as after a restart.
      final restarted = AuthRepoImpl(
        remote: getIt(),
        local: AuthLocal(keyValueStore: fakeStore),
        tokens: fakeTokens,
        sessionExpired: const Stream.empty(),
      );
      await restarted.restoreSession();
      expect(restarted.currentUser?.email, SampleBackend.patientEmail);
      expect(restarted.currentUser?.patientId, SampleBackend.patientGuid);

      await getIt<AuthRepo>().logout();
      final afterLogout = AuthRepoImpl(
        remote: getIt(),
        local: AuthLocal(keyValueStore: fakeStore),
        tokens: fakeTokens,
        sessionExpired: const Stream.empty(),
      );
      await afterLogout.restoreSession();
      expect(afterLogout.currentUser, isNull);
    });

    test('without "remember me" nothing is kept on the device', () async {
      await SampleBackend.signIn(SampleBackend.patientEmail, rememberMe: false);
      expect(fakeTokens.current, isNotNull);
      expect(await InMemoryTokenStore().restore(), isNull);
      expect(fakeStore.read('auth.session'), isNull);
    });


    test('wrong password and unverified email are told apart', () async {
      final wrong = await getIt<LoginUseCase>()(
        email: SampleBackend.patientEmail,
        password: 'Nope1234!',
        rememberMe: true,
      );
      expect(
        wrong.fold((failure) => (failure as AuthFailure).error, (_) => null),
        AuthError.incorrectPassword,
      );

      final unverified = await getIt<LoginUseCase>()(
        email: SampleBackend.unverifiedEmail,
        password: SampleBackend.password,
        rememberMe: true,
      );
      expect(
        unverified.fold(
          (failure) => (failure as AuthFailure).error,
          (_) => null,
        ),
        AuthError.emailNotVerified,
      );
      expect(getIt<AuthRepo>().currentUser, isNull);
      expect(fakeTokens.current, isNull);
    });

    test(
      'a professional waiting for approval sees the server reason',
      () async {
        fakeApi.on(
          'POST',
          '/api/Auth/login',
          (_) => FakeResponse.error(
            403,
            'Your pharmacist account is awaiting admin verification.',
          ),
        );
        final result = await getIt<LoginUseCase>()(
          email: SampleBackend.pharmacistEmail,
          password: SampleBackend.password,
          rememberMe: true,
        );
        final failure = result.fold(
          (failure) => failure as AuthFailure,
          (_) => null,
        )!;
        expect(failure.error, AuthError.awaitingApproval);
        expect(failure.serverMessage, contains('awaiting admin verification'));
      },
    );

    test('the server ending the session signs the user out', () async {
      await SampleBackend.signIn(SampleBackend.patientEmail);
      fakeApi.on('GET', '/api/account/me', (_) => const FakeResponse(401));

      final changes = <Object?>[];
      getIt<AuthRepo>().userChanges.listen(changes.add);
      await getIt<AuthRepo>().refreshUser();
      await Future<void>.delayed(Duration.zero);

      expect(getIt<AuthRepo>().currentUser, isNull);
      expect(fakeTokens.current, isNull);
      expect(changes.last, isNull);
    });
  });

  group('registering', () {
    setUp(() async {
      await setUpDependencies();
      fakeApi
        ..on(
          'POST',
          '/api/Auth/register/patient',
          (request) => FakeResponse.created({
            'userId': 'new',
            'fullName': request.json['fullName'],
            'email': request.json['email'],
            'roles': ['Patient'],
            'verificationStatus': null,
            'requiresEmailConfirmation': true,
            'verificationEmailSent': true,
            'message': 'Registration successful.',
          }),
        )
        ..on(
          'POST',
          '/api/Auth/register/doctor',
          (request) => FakeResponse.created({
            'userId': 'doc',
            'fullName': request.json['fullName'],
            'email': request.json['email'],
            'verificationStatus': 'PendingVerification',
            'requiresEmailConfirmation': true,
            'verificationEmailSent': false,
            'message': 'Registration successful.',
          }),
        );
    });

    test('creates an account without signing in', () async {
      final result = await getIt<RegisterUseCase>()(
        fullName: 'Sara Ahmed',
        email: 'sara@example.com',
        password: SampleBackend.password,
        acceptedTerms: true,
      );
      expect(
        result.getOrElse(() => fail('$result')),
        const Registration(
          email: 'sara@example.com',
          verificationEmailSent: true,
        ),
      );
      expect(getIt<AuthRepo>().currentUser, isNull);
      final sent = fakeApi.sent('POST', '/api/Auth/register/patient').single;
      expect(sent.json['confirmPassword'], SampleBackend.password);
    });


    test('an administrator cannot be registered', () async {
      final result = await getIt<RegisterProfessionalUseCase>()(
        role: UserRole.admin,
        fullName: 'Someone',
        email: 'x@example.com',
        password: SampleBackend.password,
        application: const LicenceApplication(
          licenceId: 'X-1',
          licenceCardName: '',
        ),
        acceptedTerms: true,
      );
      expect(result.isLeft(), isTrue);
      expect(fakeApi.requests, isEmpty);
    });

    test('a weak password never reaches the server', () async {
      final result = await getIt<RegisterUseCase>()(
        fullName: 'Sara Ahmed',
        email: 'sara@example.com',
        password: 'password1',
        acceptedTerms: true,
      );
      expect(
        result.fold((failure) => (failure as AuthFailure).error, (_) => null),
        AuthError.weakPassword,
      );
      expect(fakeApi.requests, isEmpty);
    });
  });

  group('account settings', () {
    setUp(() async {
      await setUpDependencies();
      SampleBackend.install(fakeApi);
      fakeApi
        ..on(
          'PUT',
          '/api/account/me',
          (request) => FakeResponse.ok({
            'userId': 'user',
            'firstName': request.json['firstName'],
            'lastName': request.json['lastName'],
            'fullName':
                '${request.json['firstName']} ${request.json['lastName']}',
            'email': SampleBackend.patientEmail,
            'emailConfirmed': true,
            'roles': ['Patient'],
          }),
        )
        ..on(
          'POST',
          '/api/account/change-email',
          (_) => const FakeResponse(202, {'message': 'Sent.'}),
        )
        ..on(
          'POST',
          '/api/account/change-password',
          (request) => request.json['currentPassword'] == SampleBackend.password
              ? const FakeResponse.ok({'message': 'Changed.'})
              : FakeResponse.error(400, 'The current password is incorrect.'),
        );
      await SampleBackend.signIn(SampleBackend.patientEmail);
    });

    test('renames the account', () async {
      final result = await getIt<UpdateAccountUseCase>()(
        fullName: 'Sara Mahmoud Ahmed',
        email: SampleBackend.patientEmail,
      );
      expect(result.isRight(), isTrue);
      expect(getIt<AuthRepo>().currentUser?.fullName, 'Sara Mahmoud Ahmed');
      final body = fakeApi.sent('PUT', '/api/account/me').single.json;
      expect(body, {'firstName': 'Sara', 'lastName': 'Mahmoud Ahmed'});
    });

    test('a new email waits for its link', () async {
      final result = await getIt<UpdateAccountUseCase>()(
        fullName: 'Sara Ahmed',
        email: 'new@example.com',
        currentPassword: SampleBackend.password,
      );
      expect(
        result.getOrElse(() => fail('$result')).emailChangePending,
        isTrue,
      );
      expect(getIt<AuthRepo>().currentUser?.email, SampleBackend.patientEmail);
    });

    test(
      'a new password needs the current one, then ends the session',
      () async {
        final missing = await getIt<UpdateAccountUseCase>()(
          fullName: 'Sara Ahmed',
          email: SampleBackend.patientEmail,
          newPassword: 'N3wStr0ng!',
        );
        expect(
          missing.fold(
            (failure) => (failure as AuthFailure).error,
            (_) => null,
          ),
          AuthError.emptyCurrentPassword,
        );

        final wrong = await getIt<UpdateAccountUseCase>()(
          fullName: 'Sara Ahmed',
          email: SampleBackend.patientEmail,
          newPassword: 'N3wStr0ng!',
          currentPassword: 'Wrong123!',
        );
        expect(
          wrong.fold((failure) => (failure as AuthFailure).error, (_) => null),
          AuthError.incorrectPassword,
        );
        expect(getIt<AuthRepo>().currentUser, isNotNull);

        final changed = await getIt<UpdateAccountUseCase>()(
          fullName: 'Sara Ahmed',
          email: SampleBackend.patientEmail,
          newPassword: 'N3wStr0ng!',
          currentPassword: SampleBackend.password,
        );
        expect(
          changed.getOrElse(() => fail('$changed')).passwordChanged,
          isTrue,
        );
        expect(getIt<AuthRepo>().currentUser, isNull);
        expect(fakeTokens.current, isNull);
      },
    );
  });

  test('server messages survive as failures', () {
    final failure = ServerFailure.from(
      const ApiException(ApiErrorKind.badRequest, messages: ['Nope.']),
    );
    expect(failure.messages, ['Nope.']);
  });
}
