import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:roshita/core/utils/role_routes/pharmacist_routes.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/core/utils/service_locator.dart';
import 'package:roshita/features/onboarding/domain/repos/onboarding_repo.dart';
import 'package:roshita/features/pharmacist/domain/entities/pharmacist_failure.dart';
import 'package:roshita/features/pharmacist/domain/entities/pharmacy_patient.dart';
import 'package:roshita/features/pharmacist/domain/repos/pharmacist_repo.dart';
import 'package:roshita/features/pharmacist/domain/helpers/patient_session_memory.dart';
import 'package:roshita/features/pharmacist/domain/usecases/find_patient_use_case.dart';
import 'package:roshita/features/pharmacist/domain/usecases/request_patient_access_use_case.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription_draft.dart';
import 'package:roshita/features/prescriptions/domain/usecases/record_prescription_use_case.dart';
import 'package:roshita/features/settings/domain/entities/app_preferences.dart';
import 'package:roshita/features/settings/domain/repos/settings_repo/settings_repo.dart';

import 'helpers/fake_api.dart';
import 'helpers/sample_backend.dart';
import 'helpers/screen_actions.dart';
import 'helpers/test_app.dart';

const _patient = '6f1c2a4e-8d3b-4c1f-9a7e-2b5d8c0e1f34';
const _base = '/api/pharmacists';

Map<String, dynamic> _found(String access) => {
  'patientId': _patient,
  'fullName': 'Sara Ahmed',
  'relationshipStatus': access,
};

Map<String, dynamic> _paged(List<Object> results) => {
  'pageNumber': 1,
  'pageSize': 100,
  'totalCount': results.length,
  'results': results,
};

Map<String, dynamic> _suggestion({String status = 'Pending'}) => {
  'id': 5,
  'prescriptionId': 31,
  'prescriptionItemId': 77,
  'originalDrugName': 'Amoxicillin',
  'proposedDrugName': 'Azithromycin',
  'alternativeType': 'DifferentActiveIngredient',
  'reason': 'Documented penicillin allergy.',
  'status': status,
  'createdByName': 'Omar Khaled',
  'createdAt': '2026-11-29T09:41:00',
};

/// Answers the pharmacist endpoints as the API reference shapes them.
void _install({String access = 'None'}) {
  fakeApi
    ..on(
      'GET',
      '$_base/me/dashboard',
      (_) => const FakeResponse.ok({
        'prescriptionsCreated': 9,
        'referredToDoctor': 3,
        'uniqueRegisteredPatients': 5,
      }),
    )
    ..on(
      'GET',
      '$_base/me/patients',
      (_) => FakeResponse.ok(
        _paged([
          {
            'patientId': _patient,
            'fullName': 'Sara Ahmed',
            'approvedAt': '2026-11-28T10:05:00',
            'prescriptionCount': 2,
          },
        ]),
      ),
    )
    ..on(
      'GET',
      '$_base/patients/:id/profile',
      (_) => FakeResponse.ok({
        'patientId': _patient,
        'fullName': 'Sara Ahmed',
        'approvedAt': '2026-11-28T10:05:00',
        'profile': SampleBackend.profile(),
      }),
    )
    ..on(
      'GET',
      '$_base/patients/:id/prescriptions',
      (_) => FakeResponse.ok(_paged([SampleBackend.prescription()])),
    )
    ..on(
      'POST',
      '$_base/patients/:id/access-requests',
      (_) => const FakeResponse.created({
        'requestId': 1,
        'status': 'Pending',
        'requestedAt': '2026-11-29T09:41:00',
      }),
    )
    ..on('GET', '$_base/patients/:id', (_) => FakeResponse.ok(_found(access)))
    ..on(
      'GET',
      '/api/alternative-suggestions/created-by-me',
      (_) => FakeResponse.ok(
        _paged([_suggestion(), _suggestion(status: 'Rejected')..['id'] = 6]),
      ),
    )
    ..on(
      'POST',
      '/api/prescription-items/:id/alternative-suggestions',
      (_) => FakeResponse.created(_suggestion()),
    )
    ..on(
      'GET',
      '/api/drugs/search',
      (_) => const FakeResponse.ok({
        'results': [
          {'drugBankId': 'DB01060', 'name': 'Amoxicillin'},
          {'drugBankId': 'DB00207', 'name': 'Azithromycin'},
        ],
      }),
    )
    ..on(
      'GET',
      '/api/drugs/:id',
      (request) => FakeResponse.ok({
        'drugBankId': request.params['id'],
        'name': request.params['id'] == 'DB01060'
            ? 'Amoxicillin'
            : 'Azithromycin',
        'categories': ['Anti-Bacterial Agents'],
        'indication': 'Bacterial infections.',
      }),
    );
}

Future<void> _signIn() => SampleBackend.signIn(SampleBackend.pharmacistEmail);

Future<void> _open(WidgetTester tester, String location, {Size? size}) async {
  await openApp(tester, location, size: size ?? phone);
}

void main() {
  setUp(() async {
    await setUpDependencies();
    SampleBackend.install(fakeApi);
    _install();
    await getIt<OnboardingRepo>().complete();
  });

  group('pharmacist data', () {
    setUp(_signIn);


    test('a status it does not know grants nothing', () async {
      _install(access: 'SomethingNew');
      final found = await getIt<FindPatientUseCase>().byId(_patient);
      final access = found.getOrElse(() => throw 'patient').access;
      expect(access, PatientAccess.unknown);
      expect(access.isGranted, isFalse);
      expect(access.canRequest, isFalse);
    });

    test('a profile that did not arrive is not an empty one', () async {
      fakeApi.on(
        'GET',
        '$_base/patients/:id/profile',
        (_) => const FakeResponse.ok({
          'patientId': _patient,
          'fullName': 'Sara Ahmed',
          'approvedAt': '2026-11-28T10:05:00',
        }),
      );
      final result = await getIt<PharmacistRepo>().getProfile(_patient);
      expect(result.isLeft(), isTrue);
    });

    test('tells a missing endpoint from a missing patient', () async {
      fakeApi.on('GET', '$_base/patients/:id', (_) => const FakeResponse(404));
      final missingRoute = await getIt<PharmacistRepo>().findById(_patient);
      missingRoute.fold(
        (failure) => expect(
          failure,
          const PharmacistFailure(PharmacistError.notOnServer),
        ),
        (_) => fail('not refused'),
      );

      fakeApi.on(
        'GET',
        '$_base/patients/:id',
        (_) => FakeResponse.error(404, 'No registered patient matches.'),
      );
      final missingPatient = await getIt<PharmacistRepo>().findById(_patient);
      missingPatient.fold(
        (failure) => expect((failure as ServerFailure).messages, [
          'No registered patient matches.',
        ]),
        (_) => fail('not refused'),
      );
    });

    test('nothing but an ID is sent to look a patient up', () async {
      final before = fakeApi.requests.length;
      for (final raw in ['', '   ', 'a b', '../admin', 'x' * 129]) {
        final result = await getIt<FindPatientUseCase>().byId(raw);
        expect(result.isLeft(), isTrue, reason: raw);
      }
      expect(fakeApi.requests, hasLength(before));
    });

    test('a request is remembered as waiting, never as access', () async {
      final patient = (await getIt<FindPatientUseCase>().byId(_patient))
          .getOrElse(() => throw 'patient');
      await getIt<RequestPatientAccessUseCase>()(patient);
      final memory = getIt<PatientSessionMemory>();
      expect(memory.requests.single.patient.access, PatientAccess.pending);
      expect(memory.recent.single.access, PatientAccess.pending);

      // Another account does not see them.
      await SampleBackend.signIn(SampleBackend.patientEmail);
      expect(memory.requests, isEmpty);
      expect(memory.recent, isEmpty);
    });

    test('a found patient is recorded for by their ID alone', () async {
      fakeApi.on(
        'POST',
        '/api/prescriptions/pharmacist',
        (_) => FakeResponse.created(SampleBackend.prescription()),
      );
      PharmacistPrescriptionDraft draft(String? patientId) =>
          PharmacistPrescriptionDraft(
            patientId: patientId,
            patientEmail: '',
            patientDateOfBirth: null,
            prescriptionDate: DateTime.now(),
            source: RecordedSource.paper,
            doctorName: 'Dr. Samir',
            items: const [
              PrescriptionItemDraft(
                drugName: 'Panadol',
                dosageAmount: 1,
                doseUnit: 'tablet',
                frequency: 'Twice daily',
                route: 'Oral',
              ),
            ],
          );
      expect(
        (await getIt<RecordPrescriptionUseCase>()(draft(null))).isLeft(),
        isTrue,
      );
      expect(
        (await getIt<RecordPrescriptionUseCase>()(draft(_patient))).isRight(),
        isTrue,
      );
      final sent = fakeApi.sent('POST', '/api/prescriptions/pharmacist');
      final body = sent.single.json as Map;
      expect(body['patientId'], _patient);
      expect(body.containsKey('patientEmail'), isFalse);
      expect(body.containsKey('patientDateOfBirth'), isFalse);
    });
  });

  testWidgets('looks a patient up and asks for access', (tester) async {
    await tester.runAsync(_signIn);
    await _open(tester, PharmacistRoutes.homePath);
    await tapText(tester, 'Find Patient');
    expect(locationOf(tester), PharmacistRoutes.lookupPath);
    await tester.enterText(find.byType(TextField), _patient);
    await tapShown(tester, find.byTooltip('Search'));
    expect(find.text('Sara Ahmed'), findsWidgets);

    await tapText(tester, 'Send Request');
    expect(find.text('Access Request Sent!'), findsOneWidget);
    await tapShown(tester, find.byTooltip('Close'));
    expect(find.text('Sent Request'), findsOneWidget);
    expect(
      fakeApi.sent('POST', '$_base/patients/$_patient/access-requests'),
      hasLength(1),
    );

    // The card still leads to where the access stands.
    _install(access: 'Pending');
    await tester.tap(find.text('Sara Ahmed').first);
    await settle(tester);
    expect(locationOf(tester), PharmacistRoutes.accessPath(_patient));
    expect(find.text('Pending Patient Consent'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('shows the answer of the patient without opening the request', (
    tester,
  ) async {
    await tester.runAsync(_signIn);
    await _open(tester, PharmacistRoutes.homePath);
    await tapText(tester, 'Find Patient');
    await tester.enterText(find.byType(TextField), _patient);
    await tapShown(tester, find.byTooltip('Search'));
    await tapText(tester, 'Send Request');
    _install(access: 'Pending');
    await tapShown(tester, find.byTooltip('Close'));
    // Back on the home, where the request is listed.
    while (locationOf(tester) != PharmacistRoutes.homePath) {
      await tester.binding.handlePopRoute();
      await settle(tester);
    }
    await tester.pump(const Duration(seconds: 16));
    await settle(tester);
    expect(find.text('Waiting for the patient'), findsWidgets);

    // The patient accepts on their own phone.
    _install(access: 'Authorized');
    await tester.pump(const Duration(seconds: 16));
    await settle(tester);
    expect(find.text('Waiting for the patient'), findsNothing);
    expect(find.text('Access Granted'), findsWidgets);
    expect(tester.takeException(), isNull);
  });

  testWidgets('says nobody has an ID the server does not know', (tester) async {
    fakeApi.on(
      'GET',
      '$_base/patients/:id',
      (_) => FakeResponse.error(404, 'No registered patient matches.'),
    );
    await tester.runAsync(_signIn);
    await _open(tester, PharmacistRoutes.lookupPath);
    await tester.enterText(find.byType(TextField), _patient);
    await tapShown(tester, find.byTooltip('Search'));
    expect(find.text('Patient Not Found'), findsOneWidget);
    expect(find.text('Send Request'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('lists alternatives of a drug with the disclaimer', (
    tester,
  ) async {
    fakeApi.on(
      'GET',
      '/api/drugs/:id/alternatives',
      (_) => const FakeResponse.ok({
        'drugBankId': 'DB01060',
        'drugName': 'Amoxicillin',
        'sameActiveIngredientProducts': [],
        'differentActiveIngredientCandidates': [],
        'missingInformation': [],
        'disclaimer': 'These are search candidates.',
      }),
    );
    await tester.runAsync(_signIn);
    await _open(tester, PharmacistRoutes.drugAlternativesPath);
    await tester.enterText(find.byType(TextField), 'amox');
    await settle(tester);
    // Searching is one page; a drug's alternatives are another.
    expect(find.text('Alternative Not Found'), findsNothing);
    await tapText(tester, 'Azithromycin');
    expect(
      locationOf(tester),
      PharmacistRoutes.drugAlternativesOfPath('DB00207'),
    );
    expect(find.text('Alternative Not Found'), findsOneWidget);
    expect(find.text('These are search candidates.'), findsOneWidget);
    // The search is not on the alternatives page.
    expect(find.byType(TextField), findsNothing);
    expect(tester.takeException(), isNull);

    // Back goes to the search, and from there back goes home.
    await tapShown(tester, find.byTooltip('Back'));
    expect(locationOf(tester), PharmacistRoutes.drugAlternativesPath);
    expect(find.text('Alternative Not Found'), findsNothing);
    await tapShown(tester, find.byTooltip('Back'));
    expect(locationOf(tester), PharmacistRoutes.homePath);
  });

  testWidgets('the drug guide never recommends a dose', (tester) async {
    await tester.runAsync(_signIn);
    await _open(tester, PharmacistRoutes.drugGuidePath);
    await tester.enterText(find.byType(TextField), 'amox');
    await settle(tester);
    await tapText(tester, 'Amoxicillin');
    expect(find.textContaining('does not recommend doses'), findsOneWidget);
    expect(find.text('Bacterial infections.'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('See All beside recent activities opens the inbox', (
    tester,
  ) async {
    await tester.runAsync(_signIn);
    await _open(tester, PharmacistRoutes.homePath);
    await reveal(tester, find.text('Recent Activities'));
    await tapShown(tester, find.text('See All').last);
    expect(locationOf(tester), AppRouter.notificationsPath);
    expect(find.text('Notifications'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });


  testWidgets('says when the server lacks a feature', (tester) async {
    fakeApi
      ..on('GET', '$_base/me/dashboard', (_) => const FakeResponse(404))
      ..on('GET', '$_base/me/patients', (_) => const FakeResponse(404));
    await tester.runAsync(_signIn);
    await _open(tester, PharmacistRoutes.homePath);
    const missing = "This feature isn't available on the server yet.";
    // Once for today's figures and once for the recent patients.
    expect(find.text(missing, skipOffstage: false), findsNWidgets(2));
    await tapText(tester, 'Patients');
    expect(find.text(missing, skipOffstage: false), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  for (final size in const [phone, Size(320, 568)]) {
    for (final MapEntry(key: name, value: preferences) in const {
      'light': AppPreferences(),
      'dark': AppPreferences(theme: AppThemeChoice.dark),
      'Arabic': AppPreferences(language: AppLanguage.ar),
    }.entries) {
    }
  }
}
