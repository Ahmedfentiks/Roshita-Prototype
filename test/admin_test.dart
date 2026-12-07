import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:roshita/core/utils/role_routes/admin_routes.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/core/utils/service_locator.dart';
import 'package:roshita/features/admin/domain/entities/admin_failure.dart';
import 'package:roshita/features/admin/domain/entities/erasure_request.dart';
import 'package:roshita/features/admin/domain/entities/licence_applicant.dart';
import 'package:roshita/features/admin/domain/usecases/get_erasure_requests_use_case.dart';
import 'package:roshita/features/admin/domain/usecases/erase_walk_in_use_case.dart';
import 'package:roshita/features/admin/domain/usecases/get_applicants_use_case.dart';
import 'package:roshita/features/admin/domain/usecases/get_applicant_use_case.dart';
import 'package:roshita/features/admin/domain/usecases/review_applicant_use_case.dart';
import 'package:roshita/features/authentication/domain/entities/professional_profile.dart';
import 'package:roshita/features/onboarding/domain/repos/onboarding_repo.dart';
import 'package:roshita/features/settings/domain/entities/app_preferences.dart';
import 'package:roshita/features/settings/domain/repos/settings_repo/settings_repo.dart';

import 'helpers/fake_api.dart';
import 'helpers/admin_panel_samples.dart';
import 'helpers/sample_backend.dart';
import 'helpers/screen_actions.dart';
import 'helpers/test_app.dart';

const _erasures = '/api/admin/walk-ins/erasure-requests';
const _erase = '/api/admin/walk-ins/31/erase';

Map<String, dynamic> _doctor({String status = 'PendingVerification'}) => {
  'id': 4,
  'userId': 'user-new-doctor',
  'fullName': 'Hany Saleh',
  'email': 'hany@example.com',
  'licenseNumber': 'EMS-80455',
  'bio': 'Ten years in practice.',
  'createdAt': '2026-11-28T08:00:00',
  'verificationStatus': status,
  if (status == 'Rejected') 'rejectionReason': 'The licence has expired.',
  'updatedAt': '2026-11-29T08:00:00',
};

const _pharmacist = {
  'id': 4,
  'userId': 'user-new-pharmacist',
  'fullName': 'Nour Samir',
  'email': 'nour@example.com',
  'licenseNumber': 'PH-30277',
  'createdAt': '2026-11-27T08:00:00',
};

const _request = {
  'prescriptionId': 31,
  'eraseAfter': '2027-02-27T10:00:00',
  'erasureRequestedAt': '2026-11-28T10:00:00',
  'erasureReason': 'ConsentWithdrawn',
  'erasedAt': null,
  'auditTrail': [
    {
      'action': 'ErasureRequested',
      'userName': 'Omar Khaled',
      'occurredAt': '2026-11-28T10:00:00',
    },
  ],
};

FakeResponse _nobody() => FakeResponse.error(404, 'Not found.');

/// Applicants by number with their status; every other number is unused.
void _installDoctors(
  Map<int, String> statuses, {
  List<int> waiting = const [],
}) {
  Map<String, dynamic> account(int number, String status) => {
    ..._doctor(status: status),
    'id': number,
    'fullName': 'Doctor $number',
  };
  fakeApi
    ..on(
      'GET',
      '/api/admin/pharmacists/pending',
      (_) => FakeResponse.ok([
        for (final number in waiting) account(number, 'PendingVerification'),
      ]),
    )
    ..on('GET', '/api/admin/pharmacists/:id', (request) {
      final number = int.parse(request.params['id']!);
      final status = statuses[number];
      return status == null
          ? _nobody()
          : FakeResponse.ok(account(number, status));
    });
}

Future<List<LicenceApplicant>> _all() async =>
    (await getIt<GetApplicantsUseCase>()()).getOrElse(() => throw 'no list');

int _doctorLookups() => fakeApi.requests
    .where((r) => RegExp(r'^/api/admin/pharmacists/\d+$').hasMatch(r.path))
    .length;

void _install({String doctorStatus = 'PendingVerification'}) {
  fakeApi
    ..on(
      'GET',
      '/api/admin/pharmacists/pending',
      (_) => FakeResponse.ok([_doctor()]),
    )
    ..on(
      'GET',
      '/api/admin/pharmacists/:id',
      (request) => request.params['id'] == '4'
          ? FakeResponse.ok(_doctor(status: doctorStatus))
          : _nobody(),
    )
    ..on(
      'PUT',
      '/api/admin/pharmacists/:id/approve',
      (_) => const FakeResponse.ok({'message': 'Approved.'}),
    )
    ..on(
      'PUT',
      '/api/admin/pharmacists/:id/reject',
      (_) => const FakeResponse.ok({'message': 'Rejected.'}),
    )
    ..on('GET', _erasures, (_) => const FakeResponse.ok([_request]))
    ..on(
      'POST',
      '/api/admin/walk-ins/:id/erase',
      (_) => const FakeResponse.ok(_request),
    );
}

Future<void> _signIn() => SampleBackend.signIn(SampleBackend.adminEmail);

Matcher _refused(AdminError error) => predicate<Object>(
  (result) => (result as dynamic).fold(
    (Failure failure) => failure is AdminFailure && failure.error == error,
    (_) => false,
  ) as bool,
  'is refused with $error',
);

void main() {
  setUp(() async {
    await setUpDependencies();
    SampleBackend.install(fakeApi);
    _install();
    AdminPanelSamples.install(fakeApi);
    await getIt<OnboardingRepo>().complete();
  });

  group('admin data', () {
    setUp(_signIn);


    test('a decided application cannot be decided again', () async {
      _install(doctorStatus: 'Rejected');
      final applicant = (await getIt<GetApplicantUseCase>()('pharmacist-4'))
          .getOrElse(() => throw 'applicant');
      expect(applicant.status, LicenceStatus.rejected);
      expect(applicant.profile.reviewNote, 'The licence has expired.');
      expect(
        await getIt<ReviewApplicantUseCase>()(
          applicantId: 'pharmacist-4',
          decision: LicenceDecision.approve,
          checksConfirmed: true,
        ),
        _refused(AdminError.notWaiting),
      );
      expect(fakeApi.sent('PUT', '/api/admin/pharmacists/4/approve'), isEmpty);
    });

    test('a status it does not know allows no decision', () async {
      _install(doctorStatus: 'Suspended');
      final result = await getIt<ReviewApplicantUseCase>()(
        applicantId: 'pharmacist-4',
        decision: LicenceDecision.approve,
        checksConfirmed: true,
      );
      expect(result.isLeft(), isTrue);
      expect(fakeApi.sent('PUT', '/api/admin/pharmacists/4/approve'), isEmpty);
    });

    test('lists every account, whatever its status', () async {
      _installDoctors(
        {
          1: 'Verified',
          2: 'Rejected',
          4: 'PendingVerification',
          // Seven unused numbers lie before this one.
          12: 'Approved',
          13: 'Suspended',
        },
        waiting: [4],
      );
      final all = {for (final one in await _all()) one.fullName: one};
      expect(all.keys, {
        'Doctor 1',
        'Doctor 2',
        'Doctor 4',
        'Doctor 12',
        'Doctor 13',
      });
      expect(all['Doctor 1']!.status, LicenceStatus.approved);
      expect(all['Doctor 2']!.status, LicenceStatus.rejected);
      expect(all['Doctor 4']!.isWaiting, isTrue);
      expect(all['Doctor 12']!.status, LicenceStatus.approved);
      expect(all['Doctor 13']!.isStatusKnown, isFalse);
      expect(all['Doctor 13']!.isWaiting, isFalse);
      // The search ends soon after the last account.
      expect(_doctorLookups(), 25);
    });

    test('searches as far as the last one waiting', () async {
      _installDoctors(
        {1: 'Verified', 30: 'PendingVerification'},
        waiting: [30],
      );
      expect((await _all()).map((one) => one.fullName).toSet(), {
        'Doctor 1',
        'Doctor 30',
      });
    });

    test('a long unused run ends the search', () async {
      _installDoctors({1: 'Verified', 40: 'Verified'});
      // A limit of this way of listing, until the server has a full list.
      expect((await _all()).map((one) => one.fullName), ['Doctor 1']);
      expect(_doctorLookups(), lessThanOrEqualTo(15));
    });

    test('one failing account fails the list, not hides it', () async {
      _installDoctors({1: 'Verified'});
      fakeApi.on(
        'GET',
        '/api/admin/pharmacists/:id',
        (_) => FakeResponse.error(500, 'An unexpected error occurred.'),
      );
      expect((await getIt<GetApplicantsUseCase>()()).isLeft(), isTrue);
    });

    test('nothing but its own IDs reaches the server', () async {
      final before = fakeApi.requests.length;
      for (final id in ['4', 'admin-4', 'pharmacist-', 'pharmacist-4/approve', '..']) {
        expect(
          (await getIt<GetApplicantUseCase>()(id)).isLeft(),
          isTrue,
          reason: id,
        );
      }
      expect(fakeApi.requests, hasLength(before));
    });

    test('erasing needs a reason and a confirmation', () async {
      final erase = getIt<EraseWalkInUseCase>();
      expect(
        await erase(prescriptionId: '31', reason: null, confirmed: true),
        _refused(AdminError.noErasureReason),
      );
      expect(
        await erase(
          prescriptionId: '31',
          reason: ErasureReason.patientRequest,
          confirmed: false,
        ),
        _refused(AdminError.erasureNotConfirmed),
      );
      expect(
        await erase(
          prescriptionId: '99',
          reason: ErasureReason.patientRequest,
          confirmed: true,
        ),
        _refused(AdminError.unknownRequest),
      );
      expect(
        fakeApi.requests.where((request) => request.method == 'POST'),
        // Only the log in.
        hasLength(1),
      );
    });

    test('only the administrator reads or erases', () async {
      await SampleBackend.signIn(SampleBackend.pharmacistEmail);
      final before = fakeApi.requests.length;
      expect(
        await getIt<GetErasureRequestsUseCase>()(),
        _refused(AdminError.notAdmin),
      );
      expect(
        await getIt<GetApplicantUseCase>()('pharmacist-4'),
        _refused(AdminError.notAdmin),
      );
      expect(
        await getIt<EraseWalkInUseCase>()(
          prescriptionId: '31',
          reason: ErasureReason.patientRequest,
          confirmed: true,
        ),
        _refused(AdminError.notAdmin),
      );
      expect(fakeApi.requests, hasLength(before));
    });
  });

  testWidgets('has Dashboard, Users, Verify and More, and nothing else', (
    tester,
  ) async {
    await tester.runAsync(_signIn);
    await openApp(tester, AdminRoutes.homePath);
    for (final label in ['Dashboard', 'Users', 'Verify', 'More']) {
      expect(find.text(label), findsWidgets, reason: label);
    }
    // The bottom bar holds four tabs; Erasure and Profile moved to More.
    expect(find.byType(InkResponse), findsNWidgets(4));
    expect(find.text('Drug DB'), findsNothing);
  });

  testWidgets('shows every account and filters it', (tester) async {
    _installDoctors(
      {1: 'Verified', 2: 'Rejected', 3: 'PendingVerification'},
      waiting: [3],
    );
    await tester.runAsync(_signIn);
    await openApp(tester, AdminRoutes.homePath);
    await tapText(tester, 'Verify');
    for (final name in ['Doctor 1', 'Doctor 2', 'Doctor 3']) {
      await reveal(tester, find.text(name));
      expect(find.text(name), findsOneWidget, reason: name);
    }

    Future<void> only(String filter, String name) async {
      // The filter sits above the cards, which carry the same word.
      await reveal(tester, find.byType(TextField));
      await tester.tap(find.text(filter).at(1));
      await settle(tester);
      for (final other in ['Doctor 1', 'Doctor 2', 'Doctor 3']) {
        expect(
          find.text(other, skipOffstage: false),
          other == name ? findsOneWidget : findsNothing,
          reason: '$filter: $other',
        );
      }
    }

    await only('Verified', 'Doctor 1');
    await only('Rejected', 'Doctor 2');
    await only('Pending', 'Doctor 3');
    expect(tester.takeException(), isNull);
  });

  testWidgets('an empty queue can be pulled to read it again', (tester) async {
    fakeApi
      ..on(
        'GET',
        '/api/admin/pharmacists/pending',
        (_) => const FakeResponse.ok([]),
      )
      ..on('GET', '/api/admin/pharmacists/:id', (_) => _nobody());
    await tester.runAsync(_signIn);
    await openApp(tester, AdminRoutes.homePath);
    await tapText(tester, 'Verify');
    expect(find.text('No applications here.'), findsOneWidget);

    // Someone has applied in the meantime.
    fakeApi.on(
      'GET',
      '/api/admin/pharmacists/pending',
      (_) => const FakeResponse.ok([_pharmacist]),
    );
    await tester.fling(
      find.text('No applications here.'),
      const Offset(0, 400),
      1200,
    );
    await settle(tester);
    expect(find.text('Nour Samir'), findsOneWidget);
  });

  testWidgets('approves a pharmacist after the confirmation', (tester) async {
    await tester.runAsync(_signIn);
    await openApp(tester, AdminRoutes.homePath);
    await tapText(tester, 'Verify');
    await tapText(tester, 'Hany Saleh');
    expect(find.text('Ten years in practice.'), findsOneWidget);
    final approve = find.widgetWithText(FilledButton, 'Approve account');
    await reveal(tester, approve);
    expect(tester.widget<FilledButton>(approve).onPressed, isNull);
    await tapShown(tester, find.byType(CheckboxListTile));
    await tapShown(tester, approve);
    expect(fakeApi.sent('PUT', '/api/admin/pharmacists/4/approve'), hasLength(1));
    expect(locationOf(tester), AdminRoutes.homePath);
    expect(tester.takeException(), isNull);
  });

  testWidgets('shows the server explanation of a refusal', (tester) async {
    fakeApi.on(
      'PUT',
      '/api/admin/pharmacists/:id/reject',
      (_) => FakeResponse.error(400, 'This applicant has already been reviewed.'),
    );
    await tester.runAsync(_signIn);
    await openApp(tester, AdminRoutes.applicantPath('pharmacist-4'));
    await reveal(tester, find.byType(TextField));
    await tester.enterText(find.byType(TextField), 'Expired.');
    await settle(tester);
    await tapText(tester, 'Reject');
    expect(find.text('This applicant has already been reviewed.'), findsOneWidget);
    expect(fakeApi.sent('PUT', '/api/admin/pharmacists/4/reject').single.json, {
      'reason': 'Expired.',
    });
  });

  testWidgets('erases only after the second confirmation', (tester) async {
    await tester.runAsync(_signIn);
    await openApp(tester, AdminRoutes.homePath);
    await tapText(tester, 'More');
    await tapText(tester, 'Erasure Requests');
    expect(locationOf(tester), AdminRoutes.erasuresPath);
    await tapShown(tester, find.textContaining('RX-31'));
    expect(locationOf(tester), AdminRoutes.erasurePath('31'));

    await tapText(tester, 'Erase personal details');
    expect(find.text('Erase these details?'), findsOneWidget);
    await tapText(tester, 'Cancel');
    expect(fakeApi.sent('POST', _erase), isEmpty);

    await tapText(tester, 'Erase personal details');
    await tapText(tester, 'Erase');
    expect(fakeApi.sent('POST', _erase).single.json, {
      'reason': 'ConsentWithdrawn',
    });
    expect(find.text('The personal details were erased.'), findsOneWidget);
    // Back on the list it came from.
    expect(locationOf(tester), AdminRoutes.erasuresPath);
    expect(tester.takeException(), isNull);
  });

  for (final size in const [phone, Size(320, 568), Size(844, 390)]) {
    for (final MapEntry(key: name, value: preferences) in const {
      'light': AppPreferences(),
      'dark': AppPreferences(theme: AppThemeChoice.dark),
      'Arabic': AppPreferences(language: AppLanguage.ar),
    }.entries) {
      testWidgets('admin screens, $name, large text, '
          '${size.width}x${size.height}', (tester) async {
        tester.platformDispatcher.textScaleFactorTestValue = 1.15;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        await tester.runAsync(() async {
          await _signIn();
          await getIt<SettingsRepo>().savePreferences(preferences);
        });
        await openApp(tester, AdminRoutes.homePath, size: size);
        await scrollThrough(tester);
        for (var tab = 0; tab < 4; tab++) {
          final bar = find.byType(InkResponse);
          await tester.tap(bar.at(bar.evaluate().length - 4 + tab));
          await settle(tester);
          await scrollThrough(tester);
          expect(tester.takeException(), isNull, reason: 'tab $tab');
        }
        for (final path in [
          AdminRoutes.applicantPath('pharmacist-4'),
          AdminRoutes.erasurePath('31'),
          AdminRoutes.erasurePath('99'),
          AdminRoutes.erasuresPath,
          AdminRoutes.auditPath,
          AdminRoutes.userPath(AdminPanelSamples.doctorId),
          AdminRoutes.userPath(AdminPanelSamples.lockedId),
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
