import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:roshita/core/utils/role_routes/pharmacist_routes.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/core/utils/service_locator.dart';
import 'package:roshita/features/onboarding/domain/repos/onboarding_repo.dart';
import 'package:roshita/features/pharmacist/domain/entities/pharmacist_failure.dart';
import 'package:roshita/features/pharmacist/domain/usecases/find_patient_use_case.dart';
import 'package:roshita/features/settings/domain/entities/app_preferences.dart';
import 'package:roshita/features/settings/domain/repos/settings_repo/settings_repo.dart';

import 'helpers/fake_api.dart';
import 'helpers/sample_backend.dart';
import 'helpers/screen_actions.dart';
import 'helpers/test_app.dart';

/// An account ID, which is what pharmacy endpoints know a patient by.
const _code = '6f1c2a4e-8d3b-4c1f-9a7e-2b5d8c0e1f34';
const _base = '/api/patients/me';

void _install() {
  fakeApi
    ..on(
      'GET',
      '/api/users/me/qr',
      (_) => const FakeResponse.ok({'userId': _code, 'qrPayload': _code}),
    )
    ..on(
      'GET',
      '$_base/access-requests',
      (_) => const FakeResponse.ok([
        {
          'requestId': 7,
          'pharmacistId': 'ph-1',
          'pharmacistName': 'Omar Khaled',
          'requestedAt': '2026-11-29T09:41:00',
        },
      ]),
    )
    ..on(
      'GET',
      '$_base/authorized-pharmacists',
      (_) => const FakeResponse.ok([
        {
          'pharmacistId': 'ph-2',
          'pharmacistName': 'Nour Samir',
          'approvedAt': '2026-11-20T10:00:00',
        },
      ]),
    )
    ..on(
      'POST',
      '$_base/access-requests/:id/respond',
      (_) => const FakeResponse.ok({'requestId': 7, 'status': 'Authorized'}),
    )
    ..on(
      'DELETE',
      '$_base/authorized-pharmacists/:id',
      (_) => const FakeResponse.noContent(),
    );
}

Future<void> _signInPatient() =>
    SampleBackend.signIn(SampleBackend.patientEmail);

/// A message at the bottom covers the buttons there until it goes.
Future<void> _letMessageLeave(WidgetTester tester) async {
  await tester.pump(const Duration(seconds: 5));
  await settle(tester);
}

void main() {
  setUp(() async {
    await setUpDependencies();
    SampleBackend.install(fakeApi);
    _install();
    await getIt<OnboardingRepo>().complete();
  });

  test("a doctor's number is not sent as a pharmacy ID", () async {
    await SampleBackend.signIn(SampleBackend.pharmacistEmail);
    final before = fakeApi.requests.length;
    for (final raw in ['4', '#4', ' 12 ', '1234567890']) {
      final result = await getIt<FindPatientUseCase>().byId(raw);
      result.fold(
        (failure) => expect(
          failure,
          const PharmacistFailure(PharmacistError.doctorNumber),
          reason: raw,
        ),
        (_) => fail('$raw was accepted'),
      );
    }
    expect(fakeApi.requests, hasLength(before));
  });

  testWidgets('the pharmacist is told what to ask for', (tester) async {
    await tester.runAsync(
      () => SampleBackend.signIn(SampleBackend.pharmacistEmail),
    );
    await openApp(tester, PharmacistRoutes.lookupPath);
    await tester.enterText(find.byType(TextField), '4');
    await tapShown(tester, find.byTooltip('Search'));
    expect(
      find.textContaining("That's not a pharmacy ID"),
      findsOneWidget,
    );
    expect(locationOf(tester), PharmacistRoutes.lookupPath);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the patient shows one ID, with the code that holds it', (
    tester,
  ) async {
    await tester.runAsync(_signInPatient);
    await openApp(tester, AppRouter.patientIdPath);
    expect(find.byType(QrImageView), findsOneWidget);
    // One ID and one copy button, not an ID for doctors and another for
    // pharmacies.
    expect(
      find.text(SampleBackend.patientGuid, skipOffstage: false),
      findsOneWidget,
    );
    expect(find.text('Copy ID', skipOffstage: false), findsOneWidget);
    expect(find.text('Copy pharmacy ID', skipOffstage: false), findsNothing);
    expect(find.textContaining('#'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('no QR code is drawn while the real one is missing', (
    tester,
  ) async {
    fakeApi.on(
      'GET',
      '/api/users/me/qr',
      (_) => FakeResponse.error(500, 'An unexpected error occurred.'),
    );
    await tester.runAsync(_signInPatient);
    await openApp(tester, AppRouter.patientIdPath);
    expect(find.byType(QrImageView), findsNothing);
    expect(find.text('An unexpected error occurred.'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the patient accepts a request and removes a pharmacist', (
    tester,
  ) async {
    await tester.runAsync(_signInPatient);
    await openApp(tester, AppRouter.patientIdPath);
    await tapText(tester, 'Pharmacist Access');
    expect(find.text('Omar Khaled'), findsOneWidget);
    // What will be shared is said before the choice.
    expect(find.textContaining('If you accept'), findsOneWidget);

    await tapText(tester, 'Accept');
    final answered = fakeApi.sent('POST', '$_base/access-requests/7/respond');
    expect(answered.single.json, {'decision': 'Accept'});
    await _letMessageLeave(tester);

    const removal = '$_base/authorized-pharmacists/ph-2';
    await tapText(tester, 'Remove access');
    await tapText(tester, 'Cancel');
    expect(fakeApi.sent('DELETE', removal), isEmpty);
    await tapText(tester, 'Remove access');
    await tapText(tester, 'Remove');
    expect(fakeApi.sent('DELETE', removal), hasLength(1));
    expect(tester.takeException(), isNull);
  });

  testWidgets('rejecting sends a rejection', (tester) async {
    await tester.runAsync(_signInPatient);
    await openApp(tester, AppRouter.myPharmacistsPath);
    await tapText(tester, 'Reject');
    final answered = fakeApi.sent('POST', '$_base/access-requests/7/respond');
    expect(answered.single.json, {'decision': 'Reject'});
    expect(tester.takeException(), isNull);
  });

  testWidgets('a pharmacist cannot open the patient screen', (tester) async {
    await tester.runAsync(
      () => SampleBackend.signIn(SampleBackend.pharmacistEmail),
    );
    await openApp(tester, AppRouter.myPharmacistsPath);
    expect(locationOf(tester), PharmacistRoutes.homePath);
  });

  for (final size in const [phone, Size(320, 568)]) {
    for (final MapEntry(key: name, value: preferences) in const {
      'light': AppPreferences(),
      'dark': AppPreferences(theme: AppThemeChoice.dark),
      'Arabic': AppPreferences(language: AppLanguage.ar),
    }.entries) {
      testWidgets('patient access screens, $name, large text, '
          '${size.width}x${size.height}', (tester) async {
        tester.platformDispatcher.textScaleFactorTestValue = 1.15;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        await tester.runAsync(() async {
          await _signInPatient();
          await getIt<SettingsRepo>().savePreferences(preferences);
        });
        await openApp(tester, AppRouter.patientIdPath, size: size);
        for (final path in [
          AppRouter.patientIdPath,
          AppRouter.myPharmacistsPath,
        ]) {
          routerOf(tester).go(path);
          await settle(tester);
          expect(tester.takeException(), isNull, reason: path);
          await scrollThrough(tester);
          expect(tester.takeException(), isNull, reason: '$path end');
        }
      });
    }
  }
}
