import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/core/utils/service_locator.dart';
import 'package:roshita/features/authentication/domain/entities/auth_failure.dart';
import 'package:roshita/features/authentication/domain/entities/google_registration.dart';
import 'package:roshita/features/authentication/domain/entities/professional_profile.dart';
import 'package:roshita/features/authentication/domain/repos/auth_repo.dart';
import 'package:roshita/features/medications/domain/entities/egyptian_product.dart';
import 'package:roshita/features/medications/domain/repos/drug_catalog_repo/drug_catalog_repo.dart';
import 'package:roshita/features/notifications/data/datasource/remote/notifications_remote.dart';
import 'package:roshita/features/notifications/domain/entities/app_notification.dart';
import 'package:roshita/features/notifications/domain/repos/inbox_repo/inbox_repo.dart';
import 'package:roshita/features/onboarding/domain/entities/user_role.dart';
import 'package:roshita/features/onboarding/domain/repos/onboarding_repo.dart';

import 'helpers/fake_api.dart';
import 'helpers/sample_backend.dart';
import 'helpers/test_app.dart';

Map<String, Object?> _auth({String role = 'Patient'}) => {
  'userId': 'user-google',
  'fullName': 'Sara Ahmed',
  'email': SampleBackend.patientEmail,
  'roles': [role],
  'token': 'google-access',
  'expiresAt': DateTime.now()
      .toUtc()
      .add(const Duration(hours: 2))
      .toIso8601String(),
};

AuthError? _error(Either<Failure, Object?> result) => result.fold(
  (failure) => failure is AuthFailure ? failure.error : null,
  (_) => null,
);

void main() {
  setUp(() async {
    await setUpDependencies();
    SampleBackend.install(fakeApi);
    await getIt<OnboardingRepo>().complete();
  });

  AuthRepo auth() => getIt<AuthRepo>();

  group('Google sign in', () {
    test('signs in with a fresh ID token and keeps no Google token', () async {
      fakeApi.on(
        'POST',
        '/api/Auth/google/login',
        (_) => FakeResponse.ok(_auth()),
      );
      final result = await auth().loginWithGoogle(rememberMe: false);
      expect(result.isRight(), isTrue, reason: '$result');
      final body = fakeApi.sent('POST', '/api/Auth/google/login').single.json;
      expect(body['idToken'], 'google-id-token');
      expect(body['deviceName'], startsWith('Roshita'));
      expect(fakeTokens.current?.value, 'google-access');
      expect(auth().currentUser, isNotNull);
    });

    test('asks Google for a new token each time', () async {
      fakeApi.on(
        'POST',
        '/api/Auth/google/login',
        (_) => FakeResponse.ok(_auth()),
      );
      await auth().loginWithGoogle(rememberMe: false);
      await auth().loginWithGoogle(rememberMe: false);
      expect(fakeGoogle.picks, 2);
    });

    test('closing the picker is not an error to show', () async {
      fakeGoogle.token = null;
      final result = await auth().loginWithGoogle(rememberMe: false);
      expect(_error(result), AuthError.googleCancelled);
      expect(fakeApi.requests, isEmpty);
    });

    test('is not offered where Google is not set up', () async {
      fakeGoogle.isAvailable = false;
      final result = await auth().loginWithGoogle(rememberMe: false);
      expect(_error(result), AuthError.googleNotConfigured);
      expect(fakeGoogle.picks, 0);
    });

    for (final (code, expected) in [
      ('REGISTRATION_REQUIRED', AuthError.googleRegistrationRequired),
      ('ACCOUNT_LINKING_REQUIRED', AuthError.accountLinkingRequired),
      ('GOOGLE_EMAIL_NOT_VERIFIED', AuthError.googleEmailNotVerified),
      ('INVALID_GOOGLE_TOKEN', AuthError.googleTokenInvalid),
      ('REGISTRATION_INCOMPLETE', AuthError.registrationIncomplete),
      ('PENDING_APPROVAL', AuthError.awaitingApproval),
      ('ACCOUNT_LOCKED', AuthError.accountLocked),
    ]) {
      test('answers $code with its own message', () async {
        fakeApi.on(
          'POST',
          '/api/Auth/google/login',
          (_) => FakeResponse(401, {
            'error': 'Words that can change.',
            'code': code,
          }),
        );
        final result = await auth().loginWithGoogle(rememberMe: false);
        expect(_error(result), expected);
        // A refused sign in is not an expired session.
        expect(fakeTokens.current, isNull);
      });
    }
  });

  group('Google registration', () {
    test('a patient is signed in at once', () async {
      fakeApi.on(
        'POST',
        '/api/Auth/google/register',
        (_) => FakeResponse.ok({
          'status': 'Registered',
          'email': SampleBackend.patientEmail,
          'auth': _auth(),
        }),
      );
      final result = await auth().registerWithGoogle(
        role: UserRole.patient,
        rememberMe: true,
      );
      final registration = result.getOrElse(() => throw StateError('$result'));
      expect(registration.status, GoogleRegistrationStatus.registered);
      expect(registration.user, isNotNull);
      expect(
        fakeApi
            .sent('POST', '/api/Auth/google/register')
            .single
            .json['accountType'],
        'Patient',
      );
      expect(auth().currentUser, isNotNull);
    });

    test('an address Google does not vouch for must be confirmed', () async {
      fakeApi.on(
        'POST',
        '/api/Auth/google/register',
        (_) => FakeResponse.ok({
          'status': 'EmailVerificationRequired',
          'email': 'new@example.com',
          'verificationEmailSent': true,
        }),
      );
      final result = await auth().registerWithGoogle(
        role: UserRole.patient,
        rememberMe: false,
      );
      final registration = result.getOrElse(() => throw StateError('$result'));
      expect(
        registration.status,
        GoogleRegistrationStatus.emailVerificationRequired,
      );
      expect(registration.verificationEmailSent, isTrue);
      expect(auth().currentUser, isNull);
    });


    test('an administrator cannot register', () async {
      final result = await auth().registerWithGoogle(
        role: UserRole.admin,
        rememberMe: false,
      );
      expect(_error(result), AuthError.roleNotAllowed);
    });
  });

  group('linking Google', () {
    setUp(() async {
      fakeApi.on('POST', '/api/Auth/login', (_) => FakeResponse.ok(_auth()));
      await auth().login(
        email: SampleBackend.patientEmail,
        password: SampleBackend.password,
        rememberMe: false,
      );
    });

    test('links, and says so when it already was', () async {
      fakeApi.on(
        'POST',
        '/api/Auth/google/link',
        (_) => FakeResponse.ok({'status': 'Linked'}),
      );
      expect(
        (await auth().linkGoogle()).getOrElse(() => throw StateError('x')),
        GoogleLinkResult.linked,
      );
      expect(
        fakeApi.sent('POST', '/api/Auth/google/link').single.bearer,
        'google-access',
      );

      fakeApi.on(
        'POST',
        '/api/Auth/google/link',
        (_) => FakeResponse.ok({'status': 'AlreadyLinked'}),
      );
      expect(
        (await auth().linkGoogle()).getOrElse(() => throw StateError('x')),
        GoogleLinkResult.alreadyLinked,
      );
    });

    test('a refused Google token does not sign the person out', () async {
      fakeApi.on(
        'POST',
        '/api/Auth/google/link',
        (_) => const FakeResponse(401, {
          'error': 'No.',
          'code': 'INVALID_GOOGLE_TOKEN',
        }),
      );
      final result = await auth().linkGoogle();
      expect(_error(result), AuthError.googleTokenInvalid);
      await Future<void>.delayed(Duration.zero);
      expect(auth().currentUser, isNotNull);
      expect(fakeApi.sent('POST', '/api/Auth/refresh'), isEmpty);
    });

    test('names an account that has another Google account', () async {
      fakeApi.on(
        'POST',
        '/api/Auth/google/link',
        (_) => const FakeResponse(409, {
          'error': 'x',
          'code': 'ACCOUNT_ALREADY_HAS_GOOGLE',
        }),
      );
      expect(
        _error(await auth().linkGoogle()),
        AuthError.accountHasOtherGoogle,
      );
    });

    test('signing out also signs out of Google', () async {
      await auth().logout();
      expect(fakeGoogle.signedOut, 1);
    });
  });

  group('the Egyptian catalog', () {
    DrugCatalogRepo catalog() => getIt<DrugCatalogRepo>();

    setUp(() async {
      fakeApi.on('POST', '/api/Auth/login', (_) => FakeResponse.ok(_auth()));
      await auth().login(
        email: SampleBackend.patientEmail,
        password: SampleBackend.password,
        rememberMe: false,
      );
    });

    Map<String, Object?> product(
      String id, {
      List<Map<String, Object?>>? ingredients,
    }) => {
      'egyptianDrugProductId': int.parse(id),
      'name': 'Panadol',
      'nameAr': 'بنادول',
      'allIngredientsResolved': true,
      'ingredients':
          ingredients ??
          [
            {
              'name': 'Paracetamol',
              'status': 'Matched',
              'drugBankId': 'DB00316',
              'drugBankName': 'Acetaminophen',
            },
          ],
    };

    test('a matched search lists each product by its own name', () async {
      fakeApi.on(
        'GET',
        '/api/drugs/search',
        (_) => FakeResponse.ok({
          'catalogStatus': 'Matched',
          'products': [product('7')],
          'results': [],
        }),
      );
      final result = (await catalog().searchCatalog('panadol'))
          .getOrElse(() => throw StateError('x'));
      expect(result.status, CatalogStatus.matched);
      expect(result.products.single.id, '7');
      expect(result.products.single.nameAr, 'بنادول');
      // The list shows the product by its own name, and opens its ingredient.
      final listed = result.drugs.single;
      expect(listed.name, 'Panadol');
      expect(listed.nameAr, 'بنادول');
      expect(listed.egyptianProductId, '7');
      expect(listed.activeIngredients, ['Paracetamol']);
      expect(listed.drugBankId, 'DB00316');
    });

    test('two products of one drug are listed apart', () async {
      fakeApi.on(
        'GET',
        '/api/drugs/search',
        (_) => FakeResponse.ok({
          'catalogStatus': 'Matched',
          'products': [product('7'), product('8')],
          'results': [],
        }),
      );
      final result = (await catalog().searchCatalog('para'))
          .getOrElse(() => throw StateError('x'));
      // Two products are two rows, even with the same ingredient.
      expect(result.drugs.map((d) => d.egyptianProductId), ['7', '8']);
    });

    test('an unresolved ingredient is shown as not checked', () async {
      fakeApi.on(
        'GET',
        '/api/drugs/search',
        (_) => FakeResponse.ok({
          'catalogStatus': 'Matched',
          'products': [
            {
              ...product(
                '9',
                ingredients: [
                  {'name': 'Mystery', 'status': 'Unresolved'},
                ],
              ),
              'allIngredientsResolved': false,
            },
          ],
          'results': [],
        }),
      );
      final result = (await catalog().searchCatalog('mystery'))
          .getOrElse(() => throw StateError('x'));
      expect(result.products.single.allIngredientsResolved, isFalse);
      expect(
        result.products.single.ingredients.single.status,
        IngredientStatus.unresolved,
      );
      // It is still listed, with no DrugBank drug to open.
      expect(result.drugs.single.drugBankId, isEmpty);
    });

    test(
      'a server without the catalog still answers with DrugBank drugs',
      () async {
        fakeApi.on(
          'GET',
          '/api/drugs/search',
          (_) => FakeResponse.ok({
            'results': [
              {'drugBankId': 'DB1', 'name': 'Aspirin', 'synonyms': []},
            ],
          }),
        );
        final result = (await catalog().searchCatalog('asp'))
            .getOrElse(() => throw StateError('x'));
        expect(result.status, isNull);
        expect(result.products, isEmpty);
        expect(result.drugs.single.drugBankId, 'DB1');
        expect(
          (await catalog().search('asp')).getOrElse(() => const []).single.name,
          'Aspirin',
        );
      },
    );

    test('an unavailable catalog is not remembered', () async {
      var unavailable = true;
      fakeApi.on(
        'GET',
        '/api/drugs/search',
        (_) => FakeResponse.ok(
          unavailable
              ? {'catalogStatus': 'Unavailable', 'products': [], 'results': []}
              : {
                  'catalogStatus': 'Matched',
                  'products': [product('7')],
                  'results': [],
                },
        ),
      );
      final first = (await catalog().searchCatalog('panadol'))
          .getOrElse(() => throw StateError('x'));
      expect(first.status, CatalogStatus.unavailable);
      unavailable = false;
      final second = (await catalog().searchCatalog('panadol'))
          .getOrElse(() => throw StateError('x'));
      expect(second.status, CatalogStatus.matched);
    });

    test('a matched search is remembered', () async {
      fakeApi.on(
        'GET',
        '/api/drugs/search',
        (_) => FakeResponse.ok({
          'catalogStatus': 'Matched',
          'products': [product('7')],
          'results': [],
        }),
      );
      await catalog().searchCatalog('panadol');
      await catalog().searchCatalog('panadol');
      expect(fakeApi.sent('GET', '/api/drugs/search'), hasLength(1));
    });
  });

  group('the server inbox', () {
    InboxRepo inbox() => getIt<InboxRepo>();

    setUp(() async {
      fakeApi.on('POST', '/api/Auth/login', (_) => FakeResponse.ok(_auth()));
      await auth().login(
        email: SampleBackend.patientEmail,
        password: SampleBackend.password,
        rememberMe: false,
      );
    });

    test('maps the server types, read state and targets', () async {
      fakeApi.on(
        'GET',
        '/api/notifications',
        (_) => FakeResponse.ok({
          'results': [
            {
              'id': 5,
              'type': 'PrescriptionCreated',
              'createdAt': '2026-12-01T10:00:00',
              'isRead': false,
              'relatedEntityType': 'Prescription',
              'relatedEntityId': 'rx-1',
            },
            {
              'id': 4,
              'type': 'PharmacistAccessRequested',
              'createdAt': '2026-12-01T09:00:00',
              'isRead': true,
              'relatedEntityType': 'AccessRequest',
              'relatedEntityId': 'req-9',
            },
            {
              'id': 3,
              'type': 'SomethingNew',
              'createdAt': '2026-12-01T08:00:00',
              'isRead': false,
            },
          ],
        }),
      );
      final items = (await inbox().getNotifications()).getOrElse(
        () => throw StateError('x'),
      );
      // A kind this app does not know is left out.
      expect(items, hasLength(2));
      expect(items.first.id, 'server:5');
      expect(items.first.type, NotificationType.prescriptionAdded);
      expect(items.first.isNew, isTrue);
      expect(items.first.targetId, 'rx-1');
      expect(items.last.type, NotificationType.pharmacistRequest);
      expect(items.last.isNew, isFalse);
      // The ID of a request cannot be opened by any screen.
      expect(items.last.targetId, isEmpty);
    });

    test('reading one tells the server', () async {
      fakeApi.on(
        'PUT',
        '/api/notifications/5/read',
        (_) => const FakeResponse.noContent(),
      );
      final result = await inbox().markRead('server:5');
      expect(result.isRight(), isTrue);
      expect(fakeApi.sent('PUT', '/api/notifications/5/read'), hasLength(1));
    });

    test('registers and removes this device', () async {
      fakeApi
        ..on(
          'POST',
          '/api/notifications/devices',
          (_) => const FakeResponse.noContent(),
        )
        ..on(
          'POST',
          '/api/notifications/devices/unregister',
          (_) => const FakeResponse.noContent(),
        );
      final remote = getIt<NotificationsRemote>();
      await remote.registerDevice(
        token: 'new',
        platform: 'android',
        previousToken: 'old',
      );
      await remote.registerDevice(
        token: 'same',
        platform: 'android',
        previousToken: 'same',
      );
      await remote.unregisterDevice('new');
      final sent = fakeApi.sent('POST', '/api/notifications/devices');
      expect(sent.first.json, {
        'fcmToken': 'new',
        'platform': 'android',
        'previousFcmToken': 'old',
      });
      // Telling the server the token it already has replaced nothing.
      expect(sent.last.json, {'fcmToken': 'same', 'platform': 'android'});
      expect(
        fakeApi
            .sent('POST', '/api/notifications/devices/unregister')
            .single
            .json,
        {'fcmToken': 'new'},
      );
    });
  });
}
