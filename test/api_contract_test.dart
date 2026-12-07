import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:roshita/core/utils/network/api_client.dart';
import 'package:roshita/core/utils/network/api_config.dart';
import 'package:roshita/core/utils/network/api_exception.dart';
import 'package:roshita/core/utils/service_locator.dart';
import 'package:roshita/features/onboarding/domain/repos/onboarding_repo.dart';

import 'helpers/fake_api.dart';
import 'helpers/sample_backend.dart';
import 'helpers/screen_actions.dart';
import 'helpers/test_app.dart';

void main() {
  patientIdFieldTests();

  test('the version sent to the server is the one in pubspec.yaml', () {
    final pubspec = File('pubspec.yaml').readAsStringSync();
    final version = RegExp(
      r'^version:\s*(\S+)',
      multiLine: true,
    ).firstMatch(pubspec)?.group(1);
    expect(ApiConfig.appVersion, version);
  });

  group('patient IDs', () {


  });

  group('the server asking the app to wait or update', () {
    setUp(() async {
      await setUpDependencies();
      SampleBackend.install(fakeApi);
      await getIt<OnboardingRepo>().complete();
    });

    test('tells the server which version this is, on every call', () async {
      fakeApi.on('GET', '/api/account/me', (_) => const FakeResponse.ok({}));
      await getIt<ApiClient>().get('/api/account/me', auth: false);
      expect(
        fakeApi.requests.last.headers.entries
            .singleWhere((e) => e.key.toLowerCase() == 'x-app-version')
            .value,
        ApiConfig.appVersion,
      );
    });

    test('426 is an update to make, not a session to end', () async {
      fakeApi.on(
        'GET',
        '/api/account/me',
        (_) => const FakeResponse(426, {
          'code': 'APP_UPDATE_REQUIRED',
          'minimumSupportedVersion': '2.0.0',
          'forceUpdate': true,
        }),
      );
      await expectLater(
        getIt<ApiClient>().get('/api/account/me', auth: false),
        throwsA(
          isA<ApiException>()
              .having((e) => e.kind, 'kind', ApiErrorKind.updateRequired)
              .having((e) => e.code, 'code', 'APP_UPDATE_REQUIRED'),
        ),
      );
    });

    test('maintenance keeps the server\'s own message and code', () async {
      fakeApi.on(
        'GET',
        '/api/account/me',
        (_) => const FakeResponse(503, {
          'error': 'Back at noon.',
          'code': 'MAINTENANCE_MODE',
        }),
      );
      await expectLater(
        getIt<ApiClient>().get('/api/account/me', auth: false),
        throwsA(
          isA<ApiException>()
              .having((e) => e.kind, 'kind', ApiErrorKind.serviceUnavailable)
              .having((e) => e.message, 'message', 'Back at noon.')
              .having((e) => e.code, 'code', 'MAINTENANCE_MODE'),
        ),
      );
    });
  });
}

void patientIdFieldTests() {
  group('the patient ID field of a doctor', () {
    setUp(() async {
      await setUpDependencies();
      SampleBackend.install(fakeApi);
      await getIt<OnboardingRepo>().complete();
      fakeApi.on(
        'POST',
        '/api/doctor-patient-relationships/doctor/request/:id',
        (_) => FakeResponse.created(SampleBackend.link(status: 'Pending')),
      );
      await SampleBackend.signIn(SampleBackend.doctorEmail);
    });


  });
}
