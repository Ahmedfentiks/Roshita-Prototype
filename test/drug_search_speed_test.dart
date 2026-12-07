import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:roshita/core/utils/network/api_client.dart';
import 'package:roshita/core/utils/role_routes/pharmacist_routes.dart';
import 'package:roshita/core/utils/service_locator.dart';
import 'package:roshita/features/alternative_medications/domain/repos/alternatives_repo.dart';
import 'package:roshita/features/medications/domain/repos/drug_catalog_repo/drug_catalog_repo.dart';
import 'package:roshita/features/medications/presentation/manager/drug_search/drug_search_cubit.dart';
import 'package:roshita/features/onboarding/domain/repos/onboarding_repo.dart';

import 'helpers/fake_api.dart';
import 'helpers/sample_backend.dart';
import 'helpers/screen_actions.dart';
import 'helpers/test_app.dart';

const _search = '/api/drugs/search';
const _slowNote = 'The drug database is slow to answer. Still searching…';

FakeResponse _found(String name) => FakeResponse.ok({
  'results': [
    {'drugBankId': 'DB00316', 'name': name},
  ],
});

/// Answers each search with a drug named after what was asked.
void _answerAtOnce() => fakeApi.on(
  'GET',
  _search,
  (request) => _found('Found ${request.query['q']}'),
);

/// Holds every search until the test answers it.
Map<String, Completer<FakeResponse>> _holdAnswers() {
  final held = <String, Completer<FakeResponse>>{};
  fakeApi.on(
    'GET',
    _search,
    (request) => (held[request.query['q']!] = Completer<FakeResponse>()).future,
  );
  return held;
}

List<String> _asked() => [
  for (final request in fakeApi.sent('GET', _search)) request.query['q']!,
];

DrugCatalogRepo get _drugs => getIt<DrugCatalogRepo>();

Future<void> _pause([int milliseconds = 30]) =>
    Future<void>.delayed(Duration(milliseconds: milliseconds));

void main() {
  setUp(() async {
    await setUpDependencies();
    SampleBackend.install(fakeApi);
    _answerAtOnce();
    await getIt<OnboardingRepo>().complete();
  });

  group('asking the drug database', () {
    setUp(() => SampleBackend.signIn(SampleBackend.pharmacistEmail));

    test('a search already answered is not asked again', () async {
      final first = await _drugs.search('Panadol');
      final again = await _drugs.search('  panadol ');
      expect(again, first);
      expect(_asked(), ['Panadol']);
    });

    test('a failed search is asked again', () async {
      fakeApi.on(
        'GET',
        _search,
        (_) => FakeResponse.error(500, 'An unexpected error occurred.'),
      );
      expect((await _drugs.search('panadol')).isLeft(), isTrue);
      _answerAtOnce();
      expect((await _drugs.search('panadol')).isRight(), isTrue);
      expect(_asked(), hasLength(2));
    });

    test('the same search on its way is sent once', () async {
      final held = _holdAnswers();
      final one = _drugs.search('panadol');
      final two = _drugs.search('PANADOL');
      await _pause();
      held['panadol']!.complete(_found('Paracetamol'));
      expect((await one).isRight(), isTrue);
      expect(await two, await one);
      expect(_asked(), ['panadol']);
    });

    test('a newer search drops the older one', () async {
      final held = _holdAnswers();
      final older = _drugs.search('pana');
      await _pause();
      final newer = _drugs.search('panadol');
      // It ends without waiting for the server.
      expect((await older).isLeft(), isTrue);
      await _pause();
      held['panadol']!.complete(_found('Paracetamol'));
      expect((await newer).isRight(), isTrue);

      // What was dropped is asked afresh.
      _answerAtOnce();
      expect((await _drugs.search('pana')).isRight(), isTrue);
      expect(_asked(), ['pana', 'panadol', 'pana']);
    });

    test('only the latest searches are kept', () async {
      for (var i = 0; i <= 50; i++) {
        await _drugs.search('drug$i');
      }
      await _drugs.search('drug50');
      expect(_asked(), hasLength(51));
      await _drugs.search('drug0');
      expect(_asked(), hasLength(52));
    });

    test('drug requests wait the same 60 seconds as the others', () async {
      final waits = <String, Duration?>{};
      getIt<ApiClient>().dio.interceptors.add(
        InterceptorsWrapper(
          onRequest: (options, handler) {
            waits[options.uri.path] = options.receiveTimeout;
            handler.next(options);
          },
        ),
      );
      await _drugs.search('panadol');
      await _drugs.getDetails('DB00316');
      await getIt<AlternativesRepo>().getCandidates('DB00316');
      await getIt<ApiClient>().get('/api/account/me');
      const wait = Duration(seconds: 60);
      expect(waits[_search], wait);
      expect(waits['/api/drugs/DB00316'], wait);
      expect(waits['/api/drugs/DB00316/alternatives'], wait);
      expect(waits['/api/account/me'] ?? wait, wait);
    });

    test('typing on sends only what it stops at', () async {
      final cubit = DrugSearchCubit(
        drugCatalogRepo: _drugs,
        debounce: const Duration(milliseconds: 60),
      );
      addTearDown(cubit.close);
      for (final text in ['pa', 'pan', 'pana', 'panadol']) {
        cubit.search(text);
        await _pause(10);
      }
      await _pause(200);
      expect(_asked(), ['panadol']);
      expect(cubit.state.results.single.name, 'Found panadol');
    });

    test('a late answer does not replace newer text', () async {
      final held = _holdAnswers();
      final cubit = DrugSearchCubit(
        drugCatalogRepo: _drugs,
        debounce: const Duration(milliseconds: 100),
      );
      addTearDown(cubit.close);
      cubit.search('pana');
      await _pause(160);
      // Typed on, and the older answer arrives before the pause is over.
      cubit.search('panadol');
      held['pana']!.complete(_found('Old'));
      await _pause(20);
      expect(cubit.state.query, 'panadol');
      expect(cubit.state.isSearching, isTrue);
      expect(cubit.state.results, isEmpty);
    });
  });

  testWidgets('a slow search says it is still searching', (tester) async {
    final held = _holdAnswers();
    await tester.runAsync(
      () => SampleBackend.signIn(SampleBackend.pharmacistEmail),
    );
    await openApp(tester, PharmacistRoutes.alternativeSearchPath('31'));
    await tester.enterText(find.byType(TextField), 'panadol');
    await tester.pump(const Duration(seconds: 1));
    await settle(tester);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.text(_slowNote), findsNothing);

    await tester.pump(const Duration(seconds: 4));
    expect(find.text(_slowNote), findsOneWidget);

    held['panadol']!.complete(_found('Paracetamol'));
    await settle(tester);
    expect(find.text('Paracetamol'), findsOneWidget);
    expect(find.text(_slowNote), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
