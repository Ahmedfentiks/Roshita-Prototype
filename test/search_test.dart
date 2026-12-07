import 'package:roshita/core/widgets/loading_placeholder.dart';

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:roshita/core/utils/role_routes/pharmacist_routes.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/core/utils/service_locator.dart';
import 'package:roshita/features/onboarding/domain/repos/onboarding_repo.dart';
import 'package:roshita/features/search/domain/entities/search_result.dart';
import 'package:roshita/features/search/domain/entities/search_scope.dart';
import 'package:roshita/features/search/presentation/manager/search/search_cubit.dart';
import 'package:roshita/features/search/domain/usecases/patient_search_use_case.dart';
import 'package:roshita/features/search/domain/usecases/pharmacist_search_use_case.dart';

import 'helpers/fake_api.dart';
import 'helpers/sample_backend.dart';
import 'helpers/screen_actions.dart';
import 'helpers/test_app.dart';

const _myPrescriptions = '/api/prescriptions/my';
const _approved = '/api/pharmacists/me/patients';

Map<String, dynamic> _paged(List<Object> results) => {
  'pageNumber': 1,
  'pageSize': 100,
  'totalCount': results.length,
  'results': results,
};

void _install() {
  fakeApi
    ..on(
      'GET',
      _approved,
      (_) => FakeResponse.ok(
        _paged([
          {
            'patientId': 'patient-1',
            'fullName': 'Sara Ahmed',
            'approvedAt': '2026-11-28T10:05:00',
            'prescriptionCount': 2,
          },
        ]),
      ),
    )
    ..on(
      'GET',
      '/api/alternative-suggestions/created-by-me',
      (_) => FakeResponse.ok(_paged([])),
    )
    ..on(
      'GET',
      '/api/drugs/search',
      (_) => const FakeResponse.ok({
        'results': [
          {'drugBankId': 'DB01060', 'name': 'Amoxicillin'},
        ],
      }),
    );
}

Future<void> _type(WidgetTester tester, String text) async {
  await tester.enterText(find.byType(TextField), text);
  await settle(tester);
}

void main() {
  setUp(() async {
    await setUpDependencies();
    SampleBackend.install(fakeApi);
    _install();
    await getIt<OnboardingRepo>().complete();
  });

  group('search rules', () {
    test('a list is read once, and again only on refresh', () async {
      await SampleBackend.signIn(SampleBackend.patientEmail);
      final search = getIt<PatientSearchUseCase>();
      Future<int> count(String query) async => (await search(
        SearchScope.prescriptions,
        query,
      )).getOrElse(() => throw 'results').length;

      expect(await count(''), 1);
      expect(await count('AMOXI'), 1);
      expect(await count('rx-31'), 1);
      expect(await count('lina'), 1);
      expect(await count('warfarin'), 0);
      expect(fakeApi.sent('GET', _myPrescriptions), hasLength(1));
      search.refresh();
      await count('');
      expect(fakeApi.sent('GET', _myPrescriptions), hasLength(2));
    });

    test('a failed list is not kept as an empty one', () async {
      await SampleBackend.signIn(SampleBackend.patientEmail);
      fakeApi.on(
        'GET',
        _myPrescriptions,
        (_) => FakeResponse.error(500, 'Broken.'),
      );
      final search = getIt<PatientSearchUseCase>();
      expect((await search(SearchScope.prescriptions, '')).isLeft(), isTrue);
      SampleBackend.install(fakeApi);
      expect((await search(SearchScope.prescriptions, '')).isRight(), isTrue);
    });

    test('the pharmacist asks the server to search patients', () async {
      await SampleBackend.signIn(SampleBackend.pharmacistEmail);
      final search = getIt<PharmacistSearchUseCase>();
      await search(SearchScope.patients, ' sara ');
      await search(SearchScope.patients, '');
      final sent = fakeApi.sent('GET', _approved);
      expect(sent.first.query['search'], 'sara');
      expect(sent.last.query.containsKey('search'), isFalse);
    });


    test('one letter is not sent to the drug database', () async {
      await SampleBackend.signIn(SampleBackend.patientEmail);
      final search = getIt<PatientSearchUseCase>();
      expect(search.minLength(SearchScope.drugs), 2);
      await search(SearchScope.drugs, 'a');
      expect(fakeApi.sent('GET', '/api/drugs/search'), isEmpty);
    });
  });

  testWidgets('patient: results, empty, prompt and a drug', (tester) async {
    await tester.runAsync(
      () => SampleBackend.signIn(SampleBackend.patientEmail),
    );
    fakeApi.on(
      'GET',
      '/api/drugs/:id',
      (_) => const FakeResponse.ok({
        'drugBankId': 'DB01060',
        'name': 'Amoxicillin',
      }),
    );
    await openApp(tester, AppRouter.searchPath);
    expect(find.textContaining('RX-31'), findsOneWidget);

    await _type(tester, 'zzz');
    expect(find.text('No results found'), findsOneWidget);

    await _type(tester, '');
    await tapText(tester, 'Drugs');
    expect(find.textContaining('at least 2 letters'), findsOneWidget);
    await _type(tester, 'amox');
    await tapText(tester, 'Amoxicillin');
    expect(locationOf(tester), AppRouter.drugPath('DB01060'));
    expect(tester.takeException(), isNull);
  });

  testWidgets('patient: an error offers a retry', (tester) async {
    await tester.runAsync(
      () => SampleBackend.signIn(SampleBackend.patientEmail),
    );
    fakeApi.on(
      'GET',
      _myPrescriptions,
      (_) => FakeResponse.error(500, 'Broken.'),
    );
    await openApp(tester, AppRouter.searchPath);
    expect(find.text('Retry'), findsOneWidget);
    SampleBackend.install(fakeApi);
    await tapText(tester, 'Retry');
    expect(find.textContaining('RX-31'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('patient: reaches search from the prescriptions tab', (
    tester,
  ) async {
    await tester.runAsync(
      () => SampleBackend.signIn(SampleBackend.patientEmail),
    );
    await openApp(tester, AppRouter.homePath);
    await tapText(tester, 'Prescriptions');
    await tapShown(tester, find.byTooltip('Search'));
    expect(locationOf(tester), AppRouter.searchPath);
    expect(tester.takeException(), isNull);
  });

  testWidgets('patient: the prescriptions tab searches prescriptions only', (
    tester,
  ) async {
    await tester.runAsync(
      () => SampleBackend.signIn(SampleBackend.patientEmail),
    );
    await openApp(tester, AppRouter.homePath);
    await tapText(tester, 'Prescriptions');
    await tapShown(tester, find.byTooltip('Search'));

    expect(find.text('Search your prescriptions'), findsOneWidget);
    // Nothing else to choose from.
    expect(find.text('My Medication'), findsNothing);
    expect(find.text('Drugs'), findsNothing);
    expect(find.textContaining('RX-31'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('patient: the medications tab searches My Medication and Drugs', (
    tester,
  ) async {
    await tester.runAsync(
      () => SampleBackend.signIn(SampleBackend.patientEmail),
    );
    await openApp(tester, AppRouter.homePath);
    await tapText(tester, 'Medications');
    await tapShown(tester, find.byTooltip('Search'));

    expect(find.text('Search your medication or the drugs'), findsOneWidget);
    expect(find.text('My Medication'), findsOneWidget);
    expect(find.text('Drugs'), findsOneWidget);
    // The prescriptions have their own tab.
    expect(find.text('Prescriptions'), findsNothing);
    expect(find.textContaining('RX-31'), findsNothing);

    await tapText(tester, 'Drugs');
    expect(find.textContaining('at least 2 letters'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });


  testWidgets('pharmacist: patients and ID lookup', (
    tester,
  ) async {
    await tester.runAsync(
      () => SampleBackend.signIn(SampleBackend.pharmacistEmail),
    );
    await openApp(tester, PharmacistRoutes.searchPath);
    expect(find.text('Sara Ahmed'), findsOneWidget);
    await tapText(tester, 'Find a patient by ID or QR code');
    expect(locationOf(tester), PharmacistRoutes.lookupPath);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a patient cannot open the pharmacist search', (tester) async {
    await tester.runAsync(
      () => SampleBackend.signIn(SampleBackend.patientEmail),
    );
    await openApp(tester, PharmacistRoutes.searchPath);
    expect(locationOf(tester), AppRouter.homePath);
  });

  const patients = '/api/doctor-patient-relationships/my-patients';

  for (final (role, email, route, path, shown) in [
    (
      'patient',
      SampleBackend.patientEmail,
      AppRouter.searchPath,
      _myPrescriptions,
      'RX-31',
    ),
    (
      'pharmacist',
      SampleBackend.pharmacistEmail,
      PharmacistRoutes.searchPath,
      _approved,
      'Sara Ahmed',
    ),
  ]) {
    testWidgets('$role: shows progress until the list arrives', (tester) async {
      final answer = Completer<FakeResponse>();
      await tester.runAsync(() => SampleBackend.signIn(email));
      fakeApi.on('GET', path, (_) => answer.future);
      await openApp(tester, route);
      expect(find.byType(LoadingPlaceholder), findsOneWidget);
      answer.complete(
        path == patients
            ? FakeResponse.ok([SampleBackend.link()])
            : FakeResponse.ok(
                _paged([
                  if (path == _approved)
                    {
                      'patientId': 'patient-1',
                      'fullName': 'Sara Ahmed',
                      'approvedAt': '2026-11-28T10:05:00',
                      'prescriptionCount': 1,
                    }
                  else
                    SampleBackend.prescription(),
                ]),
              ),
      );
      await settle(tester);
      expect(find.byType(LoadingPlaceholder), findsNothing);
      expect(find.textContaining(shown), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('$role: an empty list says there is nothing yet', (
      tester,
    ) async {
      await tester.runAsync(() => SampleBackend.signIn(email));
      fakeApi.on(
        'GET',
        path,
        (_) => path == patients
            ? const FakeResponse.ok([])
            : FakeResponse.ok(_paged([])),
      );
      await openApp(tester, route);
      expect(find.text('No results found'), findsOneWidget);
      expect(find.text('There is nothing to search here yet.'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('$role: shows the server error and retries', (tester) async {
      var broken = true;
      await tester.runAsync(() => SampleBackend.signIn(email));
      fakeApi.on('GET', path, (_) {
        if (broken) return FakeResponse.error(500, 'Broken on purpose.');
        return path == patients
            ? const FakeResponse.ok([])
            : FakeResponse.ok(_paged([]));
      });
      await openApp(tester, route);
      expect(find.text('Broken on purpose.'), findsOneWidget);
      broken = false;
      await tapText(tester, 'Retry');
      expect(find.text('Broken on purpose.'), findsNothing);
      expect(find.text('No results found'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  group('search limits', () {
    /// Every page comes back full, so only the app's own cap ends the reading.
    void endless(String path, Map<String, dynamic> Function(int id) item) {
      var id = 0;
      fakeApi.on(
        'GET',
        path,
        (_) =>
            FakeResponse.ok(_paged([for (var i = 0; i < 100; i++) item(++id)])),
      );
    }

    test('prescriptions stop after 10 pages of 100', () async {
      await SampleBackend.signIn(SampleBackend.patientEmail);
      endless(_myPrescriptions, (id) => SampleBackend.prescription(id: id));
      final found = await getIt<PatientSearchUseCase>()(
        SearchScope.prescriptions,
        '',
      );
      expect(found.getOrElse(() => throw 'results'), hasLength(1000));
      expect(fakeApi.sent('GET', _myPrescriptions), hasLength(10));
    });

    test('approved patients stop after 5 pages of 100', () async {
      await SampleBackend.signIn(SampleBackend.pharmacistEmail);
      endless(
        _approved,
        (id) => {
          'patientId': 'patient-$id',
          'fullName': 'Patient $id',
          'approvedAt': '2026-11-28T10:05:00',
        },
      );
      final found = await getIt<PharmacistSearchUseCase>()(
        SearchScope.patients,
        'patient',
      );
      expect(found.getOrElse(() => throw 'results'), hasLength(500));
      expect(fakeApi.sent('GET', _approved), hasLength(5));
    });

    test('the drug database gives its first page of 20 only', () async {
      await SampleBackend.signIn(SampleBackend.patientEmail);
      await getIt<PatientSearchUseCase>()(SearchScope.drugs, 'amox');
      final sent = fakeApi.sent('GET', '/api/drugs/search').single;
      expect(sent.query['pageNumber'], '1');
      expect(sent.query['pageSize'], '20');
    });

    test('a slow older search never replaces a newer one', () async {
      await SampleBackend.signIn(SampleBackend.pharmacistEmail);
      final slow = Completer<FakeResponse>();
      fakeApi.on('GET', _approved, (request) {
        if (request.query['search'] == 'old') return slow.future;
        return FakeResponse.ok(_paged([]));
      });
      final cubit = SearchCubit(
        roleSearchUseCase: getIt<PharmacistSearchUseCase>(),
        debounce: Duration.zero,
      );
      cubit.changeQuery('old');
      await Future<void>.delayed(const Duration(milliseconds: 20));
      cubit.changeQuery('new');
      await Future<void>.delayed(const Duration(milliseconds: 20));
      slow.complete(
        FakeResponse.ok(
          _paged([
            {
              'patientId': 'patient-1',
              'fullName': 'Old Result',
              'approvedAt': '2026-11-28T10:05:00',
            },
          ]),
        ),
      );
      await Future<void>.delayed(const Duration(milliseconds: 20));
      expect(cubit.state.query, 'new');
      expect(cubit.state.results, isEmpty);
      await cubit.close();
    });
  });
}
