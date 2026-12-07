import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/core/utils/service_locator.dart';
import 'package:roshita/features/authentication/domain/entities/auth_failure.dart';
import 'package:roshita/features/authentication/domain/repos/auth_repo.dart';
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
    await SampleBackend.signIn(SampleBackend.patientEmail);
  });

  test(
    'the password proves it, then the account is gone and signed out',
    () async {
      fakeApi.on(
        'DELETE',
        '/api/Auth/delete-account',
        (_) => const FakeResponse.noContent(),
      );
      final result = await getIt<AuthRepo>().deleteAccount(
        currentPassword: SampleBackend.password,
      );
      expect(result.isRight(), isTrue, reason: '$result');
      final sent = fakeApi.sent('DELETE', '/api/Auth/delete-account').single;
      expect(sent.json, {
        'confirmation': 'DELETE',
        'currentPassword': SampleBackend.password,
      });
      expect(getIt<AuthRepo>().currentUser, isNull);
    },
  );

  test('a missing password is refused before asking the server', () async {
    final result = await getIt<AuthRepo>().deleteAccount();
    expect(
      result.fold((f) => (f as AuthFailure).error, (_) => null),
      AuthError.emptyCurrentPassword,
    );
    expect(fakeApi.sent('DELETE', '/api/Auth/delete-account'), isEmpty);
    expect(getIt<AuthRepo>().currentUser, isNotNull);
  });

  test('a wrong password keeps the account and the session', () async {
    fakeApi.on(
      'DELETE',
      '/api/Auth/delete-account',
      (_) => const FakeResponse(400, {
        'error': 'Wrong password.',
        'code': 'REAUTHENTICATION_FAILED',
      }),
    );
    final result = await getIt<AuthRepo>().deleteAccount(
      currentPassword: 'nope',
    );
    expect(
      result.fold((f) => (f as AuthFailure).error, (_) => null),
      AuthError.reauthenticationFailed,
    );
    expect(getIt<AuthRepo>().currentUser, isNotNull);
  });

  testWidgets('the dialog shows a wrong password and then deletes', (
    tester,
  ) async {
    var attempts = 0;
    fakeApi.on('DELETE', '/api/Auth/delete-account', (request) {
      attempts++;
      return request.json['currentPassword'] == SampleBackend.password
          ? const FakeResponse.noContent()
          : const FakeResponse(400, {
              'error': 'Wrong password.',
              'code': 'REAUTHENTICATION_FAILED',
            });
    });
    await openApp(tester, AppRouter.accountSettingsPath);

    await tapText(tester, 'Delete Account');
    await tester.enterText(find.byType(TextField).last, 'wrong-password');
    await tester.tap(find.widgetWithText(FilledButton, 'Delete').last);
    await settle(tester);
    expect(attempts, 1);
    expect(find.textContaining('could not confirm it is you'), findsOneWidget);
    expect(getIt<AuthRepo>().currentUser, isNotNull);

    await tester.enterText(find.byType(TextField).last, SampleBackend.password);
    await tester.tap(find.widgetWithText(FilledButton, 'Delete').last);
    await settle(tester);
    expect(attempts, 2);
    expect(getIt<AuthRepo>().currentUser, isNull);
    expect(locationOf(tester), AppRouter.loginPath);
  });
}
