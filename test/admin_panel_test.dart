import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:roshita/core/utils/role_routes/admin_routes.dart';
import 'package:roshita/core/utils/service_locator.dart';
import 'package:roshita/core/widgets/app_dialog.dart';
import 'package:roshita/features/admin/domain/entities/admin_failure.dart';
import 'package:roshita/features/admin/domain/entities/managed_user.dart';
import 'package:roshita/features/admin/domain/repos/admin_panel_repo/admin_panel_repo.dart';
import 'package:roshita/features/admin/domain/usecases/manage_user_use_case.dart';
import 'package:roshita/features/onboarding/domain/repos/onboarding_repo.dart';

import 'helpers/admin_panel_samples.dart';
import 'helpers/fake_api.dart';
import 'helpers/sample_backend.dart';
import 'helpers/screen_actions.dart';
import 'helpers/test_app.dart';

const _users = '/api/admin/users';

Future<void> _signIn() => SampleBackend.signIn(SampleBackend.adminEmail);

AdminPanelRepo _repo() => getIt<AdminPanelRepo>();

/// A button of the dialog that is open, not the one under it.
Finder _inDialog(String label) => find.descendant(
  of: find.byType(AppDialog),
  matching: find.widgetWithText(FilledButton, label),
);

T _got<T>(Either<Object, T> result) =>
    result.getOrElse(() => throw StateError('$result'));

void main() {
  setUp(() async {
    await setUpDependencies();
    SampleBackend.install(fakeApi);
    AdminPanelSamples.install(fakeApi);
    // The verification queue and erasure list are empty here.
    fakeApi
      ..on(
        'GET',
        '/api/admin/doctors/pending',
        (_) => const FakeResponse.ok([]),
      )
      ..on(
        'GET',
        '/api/admin/pharmacists/pending',
        (_) => const FakeResponse.ok([]),
      )
      ..on(
        'GET',
        '/api/admin/walk-ins/erasure-requests',
        (_) => const FakeResponse.ok([]),
      );
    await getIt<OnboardingRepo>().complete();
  });

  group('the dashboard', () {
    setUp(() async => _signIn());

    test('reads the figures, the statuses and the charts', () async {
      final dashboard = _got(await _repo().getDashboard());
      expect(dashboard.totalUsers, 42);
      expect(dashboard.activeUsers, 27);
      expect(dashboard.pendingVerifications, 1);
      expect(dashboard.prescriptionsByStatus, {'Active': 100, 'Cancelled': 20});
      expect(dashboard.suggestionsByStatus['Approved'], 9);
      // A month names how many of each kind joined: they add up.
      expect(dashboard.newUsersPerMonth.map((p) => p.value), [5, 7]);
      expect(dashboard.newUsersPerMonth.first.label, '2026-11');
      expect(dashboard.dailyPrescriptions.map((p) => p.value), [3, 0, 7]);
      expect(dashboard.recentActivities.map((e) => e.action), [
        'UserSuspended',
        'UserDeleted',
      ]);
      expect(dashboard.limitations, hasLength(1));
    });

    test('also reads a status list, and a server with less to say', () async {
      fakeApi.on(
        'GET',
        '/api/admin/dashboard',
        (_) => const FakeResponse.ok({
          'totalUsers': 1,
          'prescriptionsByStatus': [
            {'status': 'Active', 'count': 5},
          ],
        }),
      );
      final dashboard = _got(await _repo().getDashboard());
      expect(dashboard.prescriptionsByStatus, {'Active': 5});
      expect(dashboard.suggestionsByStatus, isEmpty);
      expect(dashboard.newUsersPerMonth, isEmpty);
      expect(dashboard.totalUsers, 1);
    });

    testWidgets('is the first page, with figures, charts and the log', (
      tester,
    ) async {
      await tester.runAsync(_signIn);
      await openApp(tester, AdminRoutes.homePath);
      expect(find.text('Dashboard'), findsWidgets);
      expect(find.text('42'), findsOneWidget);
      expect(find.text('27'), findsOneWidget);
      expect(find.text('120'), findsOneWidget);
      expect(find.text('Active · 100'), findsOneWidget);
      expect(find.text('Approved · 9'), findsOneWidget);
      await reveal(tester, find.text('Recent admin actions'));
      expect(find.text('Account suspended'), findsOneWidget);
      expect(find.textContaining('Spam'), findsOneWidget);
      await reveal(tester, find.text('What these figures do not cover'));
      expect(find.textContaining('not stored'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('keeps the charts folded until they are asked for', (
      tester,
    ) async {
      await tester.runAsync(_signIn);
      await openApp(tester, AdminRoutes.homePath);
      const first = 'New patients and pharmacists per month';
      expect(find.text(first, skipOffstage: false), findsNothing);

      await tapText(tester, 'Show charts');
      expect(find.text(first), findsOneWidget);
      expect(find.text('Prescriptions per day, last 30 days'), findsOneWidget);

      await tapText(tester, 'Hide charts');
      expect(find.text(first, skipOffstage: false), findsNothing);
      expect(tester.takeException(), isNull);
    });

    testWidgets('a failing dashboard says so and can be tried again', (
      tester,
    ) async {
      fakeApi.on(
        'GET',
        '/api/admin/dashboard',
        (_) => FakeResponse.error(403, 'Forbidden.'),
      );
      await tester.runAsync(_signIn);
      await openApp(tester, AdminRoutes.homePath);
      expect(find.text('Retry'), findsOneWidget);
      fakeApi.on(
        'GET',
        '/api/admin/dashboard',
        (_) => const FakeResponse.ok(AdminPanelSamples.dashboard),
      );
      await tapText(tester, 'Retry');
      expect(find.text('42'), findsOneWidget);
    });
  });

  group('the accounts', () {
    setUp(() async => _signIn());

    test('are listed with their status, and a page at a time', () async {
      final page = _got(await _repo().getUsers(const UserFilter(), 2));
      expect(page.items.map((u) => u.fullName), [
        'Omar Zaki',
        'Sara Ahmed',
        'Mona Adel',
      ]);
      expect(page.items.last.status, AccountStatus.suspended);
      expect(page.items.last.suspendedUntil, DateTime.utc(2026, 12, 11));
      expect(page.hasMore, isFalse);
      final sent = fakeApi.sent('GET', _users).single.query;
      expect('${sent['pageNumber']}', '2');
      expect('${sent['pageSize']}', '20');
      expect(sent.containsKey('search'), isFalse);
    });

    test('are narrowed by name, role and status on the server', () async {
      await _repo().getUsers(
        const UserFilter(
          search: ' sara ',
          role: 'Patient',
          status: AccountStatus.suspended,
        ),
        1,
      );
      final query = fakeApi.sent('GET', _users).single.query;
      expect(query['search'], 'sara');
      expect(query['role'], 'Patient');
      expect(query['status'], 'Suspended');
    });

    test('a full page may have another after it', () async {
      fakeApi.on(
        'GET',
        _users,
        (_) => FakeResponse.ok({
          'items': List.generate(
            20,
            (i) => AdminPanelSamples.user('id-$i', 'Person $i'),
          ),
        }),
      );
      expect(
        _got(await _repo().getUsers(const UserFilter(), 1)).hasMore,
        isTrue,
      );
    });

    test('one account has what the server gives of it', () async {
      final user = _got(await _repo().getUser(AdminPanelSamples.doctorId));
      expect(user.firstName, 'Omar');
      expect(user.hasGoogleLogin, isTrue);
      expect(user.professional?.licenceNumber, 'D-1234');
      expect(user.professional?.verificationStatus, 'Approved');
    });

    test('an unknown account is not found', () async {
      expect((await _repo().getUser('nobody')).isLeft(), isTrue);
    });
  });

  group('what an administrator does to an account', () {
    setUp(() async => _signIn());

    final manage = () => getIt<ManageUserUseCase>();
    const id = AdminPanelSamples.patientId;

    test('renames with the first word as first name', () async {
      await manage().rename(id, '  Sara   Ahmed Hassan ');
      expect(fakeApi.sent('PUT', '$_users/$id').single.json, {
        'firstName': 'Sara',
        'lastName': 'Ahmed Hassan',
      });
      await manage().rename(id, 'Sara');
      expect(fakeApi.sent('PUT', '$_users/$id').last.json, {
        'firstName': 'Sara',
      });
    });

    test('will not rename to nothing', () async {
      final result = await manage().rename(id, '   ');
      expect(
        result.fold((f) => (f as AdminFailure).error, (_) => null),
        AdminError.nameRequired,
      );
      expect(fakeApi.sent('PUT', '$_users/$id'), isEmpty);
    });

    test('suspends until a date in UTC, with the reason when given', () async {
      final until = DateTime.now().add(const Duration(days: 7));
      await manage().suspend(id, until: until, reason: ' Spam ');
      final body = fakeApi.sent('POST', '$_users/$id/suspend').single.json;
      expect(body['reason'], 'Spam');
      expect(DateTime.parse(body['untilUtc'] as String).isUtc, isTrue);
      expect(
        DateTime.parse(body['untilUtc'] as String)
            .difference(until.toUtc())
            .inSeconds,
        0,
      );
      await manage().suspend(id, until: until, reason: '');
      expect(
        fakeApi
            .sent('POST', '$_users/$id/suspend')
            .last
            .json
            .containsKey('reason'),
        isFalse,
      );
    });

    test(
      'suspends for no less than a moment and no more than a year',
      () async {
        final now = DateTime(2026, 12, 6);
        for (final until in [
          now.subtract(const Duration(days: 1)),
          now,
          now.add(const Duration(days: 366)),
        ]) {
          final result = await manage().suspend(
            id,
            until: until,
            reason: '',
            now: now,
          );
          expect(
            result.fold((f) => (f as AdminFailure).error, (_) => null),
            AdminError.invalidSuspensionEnd,
            reason: '$until',
          );
        }
        expect(fakeApi.sent('POST', '$_users/$id/suspend'), isEmpty);
        final fine = await manage().suspend(
          id,
          until: now.add(const Duration(days: 365)),
          reason: '',
          now: now,
        );
        expect(fine.isRight(), isTrue);
      },
    );

    test('deactivates, activates and changes the role', () async {
      await manage().deactivate(id, 'Left the clinic');
      expect(fakeApi.sent('POST', '$_users/$id/deactivate').single.json, {
        'reason': 'Left the clinic',
      });
      await manage().activate(id);
      expect(fakeApi.sent('POST', '$_users/$id/activate'), hasLength(1));
      await manage().changeRole(id, 'Researcher', '');
      expect(fakeApi.sent('PUT', '$_users/$id/role').single.json, {
        'role': 'Researcher',
      });
    });

    test('deletes with a body, and only when DELETE was typed', () async {
      final refused = await manage().delete(
        id,
        confirmation: 'delete',
        reason: '',
      );
      expect(
        refused.fold((f) => (f as AdminFailure).error, (_) => null),
        AdminError.deletionNotConfirmed,
      );
      expect(fakeApi.sent('DELETE', '$_users/$id'), isEmpty);

      await manage().delete(id, confirmation: ' DELETE ', reason: 'Asked to');
      expect(fakeApi.sent('DELETE', '$_users/$id').single.json, {
        'confirmation': 'DELETE',
        'reason': 'Asked to',
      });
    });

    test('shows the server refusal, such as the last administrator', () async {
      fakeApi.on(
        'POST',
        '$_users/:id/deactivate',
        (_) => FakeResponse.error(
          400,
          'The last active administrator cannot be locked.',
        ),
      );
      final result = await manage().deactivate(id, '');
      expect(result.isLeft(), isTrue);
    });
  });

  group('the screens', () {
    testWidgets('Users lists the accounts and narrows them', (tester) async {
      await tester.runAsync(_signIn);
      await openApp(tester, AdminRoutes.homePath);
      await tapText(tester, 'Users');
      for (final name in ['Omar Zaki', 'Sara Ahmed', 'Mona Adel']) {
        expect(find.text(name), findsOneWidget, reason: name);
      }
      // Only a locked account says so.
      expect(find.text('Suspended'), findsWidgets);

      await tester.enterText(find.byType(TextField), 'sar');
      await tester.pump(const Duration(milliseconds: 500));
      await settle(tester);
      expect(fakeApi.sent('GET', _users).last.query['search'], 'sar');
      expect(find.text('Omar Zaki'), findsNothing);
      expect(find.text('Sara Ahmed'), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'zzz');
      await tester.pump(const Duration(milliseconds: 500));
      await settle(tester);
      expect(find.text('No accounts match.'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('Users narrows by role and by status', (tester) async {
      await tester.runAsync(_signIn);
      await openApp(tester, AdminRoutes.homePath);
      await tapText(tester, 'Users');
      await reveal(tester, find.text('Pharmacist').first);
      await tester.tap(find.text('Pharmacist').first);
      await settle(tester);
      expect(fakeApi.sent('GET', _users).last.query['role'], 'Pharmacist');
      expect(find.text('Sara Ahmed'), findsNothing);

      await tester.tap(find.text('Suspended').first);
      await settle(tester);
      expect(fakeApi.sent('GET', _users).last.query['status'], 'Suspended');
    });

    testWidgets('an account opens, and a locked one can be activated', (
      tester,
    ) async {
      await tester.runAsync(_signIn);
      await openApp(tester, AdminRoutes.homePath);
      await tapText(tester, 'Users');
      await tapText(tester, 'Mona Adel');
      expect(
        locationOf(tester),
        AdminRoutes.userPath(AdminPanelSamples.lockedId),
      );
      expect(find.textContaining('Suspended until'), findsOneWidget);
      // A suspended account is not suspended again.
      expect(find.text('Suspend'), findsNothing);

      await tapText(tester, 'Activate');
      await tester.tap(_inDialog('Activate'));
      await settle(tester);
      expect(
        fakeApi.sent('POST', '$_users/${AdminPanelSamples.lockedId}/activate'),
        hasLength(1),
      );
      expect(find.text('Account activated.'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('suspends an active account, for a week unless changed', (
      tester,
    ) async {
      await tester.runAsync(_signIn);
      await openApp(tester, AdminRoutes.userPath(AdminPanelSamples.patientId));
      expect(find.textContaining('Email confirmed'), findsOneWidget);
      expect(find.textContaining('Has a patient profile'), findsOneWidget);
      await tapText(tester, 'Suspend');
      expect(find.text('Suspend account'), findsOneWidget);
      await tester.tap(_inDialog('Suspend'));
      await settle(tester);
      final body = fakeApi
          .sent('POST', '$_users/${AdminPanelSamples.patientId}/suspend')
          .single
          .json;
      final days = DateTime.parse(body['untilUtc'] as String)
          .difference(DateTime.now().toUtc())
          .inDays;
      expect(days, inInclusiveRange(6, 7));
      expect(find.text('Account suspended.'), findsOneWidget);
    });

    testWidgets('deletes only when DELETE is typed, then leaves', (
      tester,
    ) async {
      await tester.runAsync(_signIn);
      await openApp(tester, AdminRoutes.homePath);
      await tapText(tester, 'Users');
      await tapText(tester, 'Sara Ahmed');
      await tapText(tester, 'Delete account');
      expect(find.textContaining('Type DELETE'), findsWidgets);

      await tester.enterText(find.byType(TextField).first, 'nope');
      await tester.tap(_inDialog('Delete'));
      await settle(tester);
      expect(find.text('Type DELETE to confirm.'), findsOneWidget);
      expect(
        fakeApi.sent('DELETE', '$_users/${AdminPanelSamples.patientId}'),
        isEmpty,
      );

      await tapText(tester, 'Delete account');
      await tester.enterText(find.byType(TextField).first, 'DELETE');
      await tester.tap(_inDialog('Delete'));
      await settle(tester);
      final sent = fakeApi.sent(
        'DELETE',
        '$_users/${AdminPanelSamples.patientId}',
      );
      expect(sent.single.json, {'confirmation': 'DELETE'});
      expect(find.text('Account deleted.'), findsOneWidget);
      expect(locationOf(tester), AdminRoutes.homePath);
      expect(tester.takeException(), isNull);
    });

    testWidgets('the server refusal is shown on the account', (tester) async {
      fakeApi.on(
        'POST',
        '$_users/:id/deactivate',
        (_) => FakeResponse.error(
          400,
          'The last active administrator cannot be locked.',
        ),
      );
      await tester.runAsync(_signIn);
      await openApp(tester, AdminRoutes.userPath(AdminPanelSamples.doctorId));
      await tapText(tester, 'Deactivate');
      await tester.tap(_inDialog('Deactivate'));
      await settle(tester);
      expect(
        find.text('The last active administrator cannot be locked.'),
        findsOneWidget,
      );
    });

    testWidgets('More leads to the audit log, which filters by action', (
      tester,
    ) async {
      await tester.runAsync(_signIn);
      await openApp(tester, AdminRoutes.homePath);
      await tapText(tester, 'More');
      await tapText(tester, 'Audit log');
      expect(locationOf(tester), AdminRoutes.auditPath);
      expect(find.text('By Test Admin'), findsNWidgets(2));
      expect(find.textContaining('Active'), findsWidgets);

      await tester.tap(find.text('Account deleted').first);
      await settle(tester);
      expect(
        fakeApi.sent('GET', '/api/admin/audit-logs').last.query['action'],
        'UserDeleted',
      );
      expect(find.text('By Test Admin'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });
}
