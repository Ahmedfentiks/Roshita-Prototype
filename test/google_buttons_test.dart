import 'package:flutter_test/flutter_test.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/core/utils/service_locator.dart';
import 'package:roshita/features/onboarding/domain/repos/onboarding_repo.dart';

import 'helpers/fake_api.dart';
import 'helpers/sample_backend.dart';
import 'helpers/screen_actions.dart';
import 'helpers/test_app.dart';

void main() {
  setUp(() async {
    await setUpDependencies();
    SampleBackend.install(fakeApi);
    await getIt<OnboardingRepo>().complete();
  });

  testWidgets('log in offers only the round Google button', (tester) async {
    fakeApi.on(
      'POST',
      '/api/Auth/google/login',
      (_) => FakeResponse.error(404, 'No account.'),
    );
    await openApp(tester, AppRouter.loginPath);

    expect(find.text('Or Continue With'), findsOneWidget);
    expect(find.byTooltip('Continue with Google'), findsOneWidget);
    // No wide labelled button any more.
    expect(find.text('Continue with Google'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the button hides when Google is not set up', (tester) async {
    fakeGoogle.isAvailable = false;
    await openApp(tester, AppRouter.loginPath);
    expect(find.byTooltip('Continue with Google'), findsNothing);
    expect(find.text('Or Continue With'), findsNothing);
  });

  testWidgets('log in with Google sends the ID token', (tester) async {
    fakeApi.on(
      'POST',
      '/api/Auth/google/login',
      (_) => const FakeResponse(401, {
        'error': 'No account.',
        'code': 'REGISTRATION_REQUIRED',
      }),
    );
    await openApp(tester, AppRouter.loginPath);
    await tapShown(tester, find.byTooltip('Continue with Google'));

    final body = fakeApi.sent('POST', '/api/Auth/google/login').single.json;
    expect(body['idToken'], 'google-id-token');
    // A new Google user is offered to sign up, not signed up silently.
    expect(find.text('Create an account with Google'), findsOneWidget);
  });

  testWidgets('sign up registers with the role chosen on the form', (
    tester,
  ) async {
    fakeApi.on(
      'POST',
      '/api/Auth/google/register',
      (_) => const FakeResponse.ok({
        'status': 'RegistrationIncomplete',
        'email': 'dr@example.com',
        'verificationEmailSent': false,
        'message': 'Licence needed.',
      }),
    );
    await openApp(tester, AppRouter.signUpPath);
    expect(find.text('Or Continue With'), findsOneWidget);

    await tapText(tester, 'Pharmacist');
    await tapShown(tester, find.byTooltip('Continue with Google'));

    // The picker opened at once, for the role that was chosen.
    final body = fakeApi.sent('POST', '/api/Auth/google/register').single.json;
    expect(body['accountType'], 'Pharmacist');
    expect(body['idToken'], 'google-id-token');
    // A pharmacist still owes the licence details.
    expect(find.text('Complete registration'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('sign up as a patient is signed in at once', (tester) async {
    fakeApi.on(
      'POST',
      '/api/Auth/google/register',
      (_) => FakeResponse.ok({
        'status': 'Registered',
        'email': SampleBackend.patientEmail,
        'verificationEmailSent': false,
        'message': '',
        'auth': {
          'userId': 'user-google',
          'fullName': 'Sara Ahmed',
          'email': SampleBackend.patientEmail,
          'roles': ['Patient'],
          'token': 'google-access',
          'expiresAt': DateTime.now()
              .toUtc()
              .add(const Duration(hours: 2))
              .toIso8601String(),
        },
      }),
    );
    await openApp(tester, AppRouter.signUpPath);
    await tapShown(tester, find.byTooltip('Continue with Google'));

    final body = fakeApi.sent('POST', '/api/Auth/google/register').single.json;
    expect(body['accountType'], 'Patient');
    expect(fakeTokens.current?.value, 'google-access');
  });

  testWidgets('closing the picker on sign up leaves the choice open', (
    tester,
  ) async {
    fakeGoogle.token = null;
    await openApp(tester, AppRouter.signUpPath);
    await tapShown(tester, find.byTooltip('Continue with Google'));

    expect(fakeApi.sent('POST', '/api/Auth/google/register'), isEmpty);
    // Still on a screen that can try again.
    expect(find.text('Continue with Google'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
