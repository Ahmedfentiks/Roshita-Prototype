import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:roshita/core/utils/role_routes/admin_routes.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/core/utils/service_locator.dart';
import 'package:roshita/features/app_status/presentation/views/service_closed_view.dart';
import 'package:roshita/features/notifications/domain/entities/app_notification.dart';
import 'package:roshita/features/notifications/domain/repos/inbox_repo/inbox_repo.dart';
import 'package:roshita/features/onboarding/domain/repos/onboarding_repo.dart';

import 'helpers/fake_api.dart';
import 'helpers/sample_backend.dart';
import 'helpers/screen_actions.dart';
import 'helpers/test_app.dart';

/// What `/api/app/config` answers.
var _config = <String, Object?>{};

void main() {
  setUp(() async {
    await setUpDependencies();
    SampleBackend.install(fakeApi);
    await getIt<OnboardingRepo>().complete();
    _config = {'maintenanceMode': false, 'updateRequired': false};
    fakeApi.on('GET', '/api/app/config', (_) => FakeResponse.ok(_config));
  });

  testWidgets('an open service shows the app', (tester) async {
    await openApp(tester, AppRouter.loginPath);
    expect(find.byType(ServiceClosedView), findsNothing);
  });

  testWidgets('maintenance covers the app with the message, until a retry '
      'finds it over', (tester) async {
    _config = {'maintenanceMode': true, 'maintenanceMessage': 'Back at noon.'};
    await openApp(tester, AppRouter.loginPath);
    expect(find.text('Under maintenance'), findsOneWidget);
    expect(find.text('Back at noon.'), findsOneWidget);

    _config = {'maintenanceMode': false};
    await tapText(tester, 'Retry');
    expect(find.byType(ServiceClosedView), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('an administrator can still reach the log in', (tester) async {
    _config = {'maintenanceMode': true};
    await openApp(tester, AppRouter.loginPath);
    await tapText(tester, 'Administrator sign in');
    expect(find.byType(ServiceClosedView), findsNothing);
  });

  testWidgets('maintenance does not cover a signed in administrator', (
    tester,
  ) async {
    _config = {'maintenanceMode': true};
    await tester.runAsync(() => SampleBackend.signIn(SampleBackend.adminEmail));
    await openApp(tester, AdminRoutes.homePath);
    expect(find.byType(ServiceClosedView), findsNothing);
  });

  testWidgets('a required update shows the version and the store link, with '
      'no way past it', (tester) async {
    _config = {
      'updateRequired': true,
      'latestVersion': '2.0.0',
      'links': {'androidStoreUrl': 'https://store.example/roshita'},
    };
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (_) async => null,
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      ),
    );
    await openApp(tester, AppRouter.loginPath);
    expect(find.text('Update Roshita'), findsOneWidget);
    expect(find.text('Latest version: 2.0.0'), findsOneWidget);
    expect(find.text('https://store.example/roshita'), findsOneWidget);
    expect(find.text('Administrator sign in'), findsNothing);
    await tapText(tester, 'Copy the store link');
    expect(find.text('Link copied'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a request refused for maintenance closes the app at once', (
    tester,
  ) async {
    fakeApi.on(
      'GET',
      '/api/PatientProfile/GetMyProfile',
      (_) => FakeResponse.ok(SampleBackend.profile()),
    );
    await tester.runAsync(
      () => SampleBackend.signIn(SampleBackend.patientEmail),
    );
    await openApp(tester, AppRouter.homePath);
    expect(find.byType(ServiceClosedView), findsNothing);

    // The administrator turns maintenance on while the person is in the app.
    _config = {'maintenanceMode': true, 'maintenanceMessage': 'Upgrading.'};
    fakeApi.on(
      'GET',
      '/api/notifications',
      (_) => const FakeResponse(503, {
        'error': 'Upgrading.',
        'code': 'MAINTENANCE_MODE',
      }),
    );
    await tester.runAsync(() => getIt<InboxRepo>().getNotifications());
    await settle(tester);
    expect(find.text('Upgrading.'), findsOneWidget);
  });

  testWidgets('being offline does not close the app', (tester) async {
    fakeApi.offline = true;
    await openApp(tester, AppRouter.loginPath);
    expect(find.byType(ServiceClosedView), findsNothing);
  });

  group('announcements', () {
    setUp(() async {
      fakeApi.on(
        'GET',
        '/api/notifications',
        (_) => const FakeResponse.ok({
          'results': [
            {
              'id': 9,
              'type': 'SystemAnnouncement',
              'title': 'New version',
              'body': 'Please update the app.',
              'createdAt': '2026-12-07T09:00:00',
              'isRead': false,
              'relatedEntityType': 'Broadcast',
              'relatedEntityId': '3',
            },
          ],
        }),
      );
      fakeApi.on(
        'PUT',
        '/api/notifications/9/read',
        (_) => const FakeResponse.noContent(),
      );
    });

    test('keep the administrator\'s own words', () async {
      await SampleBackend.signIn(SampleBackend.patientEmail);
      final item = (await getIt<InboxRepo>().getNotifications())
          .getOrElse(() => throw 'inbox')
          .single;
      expect(item.type, NotificationType.announcement);
      expect(item.title, 'New version');
      expect(item.body, 'Please update the app.');
      expect(item.targetId, isEmpty);
    });

    testWidgets('are listed in the inbox and open nothing', (tester) async {
      await tester.runAsync(
        () => SampleBackend.signIn(SampleBackend.patientEmail),
      );
      await openApp(tester, AppRouter.notificationsPath);
      expect(find.text('New version'), findsOneWidget);
      expect(find.text('Please update the app.'), findsOneWidget);
      await tapText(tester, 'New version');
      expect(locationOf(tester), AppRouter.notificationsPath);
      expect(tester.takeException(), isNull);
    });
  });
}
