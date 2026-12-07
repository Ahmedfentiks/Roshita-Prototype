import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:roshita/core/utils/role_routes/admin_routes.dart';
import 'package:roshita/core/utils/service_locator.dart';
import 'package:roshita/core/widgets/app_dialog.dart';
import 'package:roshita/features/admin/domain/entities/admin_failure.dart';
import 'package:roshita/features/admin/domain/repos/announcements_repo/announcements_repo.dart';
import 'package:roshita/features/admin/domain/usecases/send_announcement_use_case.dart';
import 'package:roshita/features/onboarding/domain/repos/onboarding_repo.dart';

import 'helpers/admin_panel_samples.dart';
import 'helpers/fake_api.dart';
import 'helpers/sample_backend.dart';
import 'helpers/screen_actions.dart';
import 'helpers/test_app.dart';

const _send = '/api/admin/notifications/broadcast';

const _sent = {
  'id': 3,
  'audience': 'Patients',
  'title': 'New version',
  'body': 'Please update the app.',
  'sentByName': 'System Admin',
  'createdAtUtc': '2026-12-06T18:50:00',
  'recipientCount': 12,
  'skippedCount': 0,
  'alreadySent': false,
};

void main() {
  setUp(() async {
    await setUpDependencies();
    SampleBackend.install(fakeApi);
    AdminPanelSamples.install(fakeApi);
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
        '/api/admin/notifications/history',
        (_) => const FakeResponse.ok({
          'pageNumber': 1,
          'totalPages': 1,
          'items': [_sent],
        }),
      )
      ..on(
        'GET',
        '/api/admin/notifications/history/3',
        (_) => const FakeResponse.ok({
          ..._sent,
          'read': 5,
          'sent': 9,
          'pending': 1,
          'noDevices': 2,
          'failed': 0,
        }),
      )
      ..on('POST', _send, (_) => const FakeResponse.created(_sent));
    await getIt<OnboardingRepo>().complete();
  });

  Future<void> signIn() => SampleBackend.signIn(SampleBackend.adminEmail);

  group('sending', () {
    setUp(signIn);

    test('carries the audience, the words and the key', () async {
      final result = await getIt<SendAnnouncementUseCase>()(
        audience: 'Doctors',
        title: ' Hello ',
        body: ' Body ',
        key: 'abc123',
      );
      expect(result.isRight(), isTrue);
      expect(fakeApi.sent('POST', _send).single.json, {
        'audience': 'Doctors',
        'title': 'Hello',
        'body': 'Body',
        'idempotencyKey': 'abc123',
      });
    });

    test('needs a title and a message', () async {
      final result = await getIt<SendAnnouncementUseCase>()(
        audience: 'All',
        title: '  ',
        body: 'Body',
        key: 'k',
      );
      expect(
        result.fold((f) => (f as AdminFailure).error, (_) => null),
        AdminError.announcementIncomplete,
      );
      expect(fakeApi.sent('POST', _send), isEmpty);
    });

    test('the history and one delivery are read', () async {
      final repo = getIt<AnnouncementsRepo>();
      final history = (await repo.getHistory(1)).getOrElse(() => throw 'none');
      expect(history.items.single.recipientCount, 12);
      expect(history.hasMore, isFalse);
      final delivery = (await repo.getDelivery('3'))
          .getOrElse(() => throw 'none');
      expect(delivery.read, 5);
      expect(delivery.noDevices, 2);
    });
  });

  testWidgets('from More: the history, one delivery, and a new announcement '
      'after a confirmation', (tester) async {
    await tester.runAsync(signIn);
    await openApp(tester, AdminRoutes.homePath);
    await tapText(tester, 'More');
    await tapText(tester, 'Announcements');
    expect(locationOf(tester), AdminRoutes.announcementsPath);
    expect(find.text('Sent to: Patients'), findsOneWidget);

    await tapText(tester, 'New version');
    expect(locationOf(tester), AdminRoutes.announcementPath('3'));
    expect(find.text('Recipients'), findsOneWidget);
    expect(find.text('No phone registered'), findsOneWidget);
    await tapShown(tester, find.byTooltip('Back'));

    await tapText(tester, 'New announcement');
    await tapText(tester, 'Pharmacists');
    await tester.enterText(find.byType(TextField).first, 'Hello');
    await tester.enterText(find.byType(TextField).last, 'A message.');
    await tapText(tester, 'Send');
    // Nothing goes out before the confirmation.
    expect(fakeApi.sent('POST', _send), isEmpty);
    await tester.tap(
      find.descendant(
        of: find.byType(AppDialog),
        matching: find.widgetWithText(FilledButton, 'Send'),
      ),
    );
    await settle(tester);
    final body = fakeApi.sent('POST', _send).single.json;
    expect(body['audience'], 'Pharmacists');
    expect('${body['idempotencyKey']}', matches(RegExp(r'^[0-9a-f]{32}$')));
    expect(find.text('Sent. Recipients: 12'), findsOneWidget);
    expect(locationOf(tester), AdminRoutes.announcementsPath);
    expect(tester.takeException(), isNull);
  });

  testWidgets('trying again after a failure keeps the key, so it is not sent '
      'twice', (tester) async {
    fakeApi.on('POST', _send, (_) => FakeResponse.error(500, 'Try later.'));
    await tester.runAsync(signIn);
    await openApp(tester, AdminRoutes.announcePath);
    await tester.enterText(find.byType(TextField).first, 'Hello');
    await tester.enterText(find.byType(TextField).last, 'A message.');
    for (var attempt = 0; attempt < 2; attempt++) {
      await tapShown(tester, find.widgetWithText(FilledButton, 'Send'));
      await tester.tap(
        find.descendant(
          of: find.byType(AppDialog),
          matching: find.widgetWithText(FilledButton, 'Send'),
        ),
      );
      await settle(tester);
    }
    expect(find.text('Try later.'), findsOneWidget);
    final keys = fakeApi
        .sent('POST', _send)
        .map((r) => r.json['idempotencyKey'])
        .toList();
    expect(keys, hasLength(2));
    expect(keys.first, keys.last);
  });

  testWidgets('Selected users: pick them, and only they are sent', (
    tester,
  ) async {
    await tester.runAsync(signIn);
    await openApp(tester, AdminRoutes.announcePath);
    await tester.enterText(find.byType(TextField).first, 'Hello');
    await tester.enterText(find.byType(TextField).last, 'A message.');
    await tapText(tester, 'Selected users');

    // Nobody chosen yet.
    await tapShown(tester, find.widgetWithText(FilledButton, 'Send'));
    expect(find.text('Choose at least one user.'), findsOneWidget);
    expect(fakeApi.sent('POST', _send), isEmpty);

    await tapText(tester, 'Choose users');
    expect(
      fakeApi.sent('GET', '/api/admin/users').last.query['status'],
      'Active',
    );
    await tapText(tester, 'Sara Ahmed');
    await tapText(tester, 'Omar Zaki');
    await tapText(tester, 'Done (2)');
    expect(find.byType(InputChip), findsNWidgets(2));

    // One is taken off again.
    await tapShown(
      tester,
      find.descendant(
        of: find.widgetWithText(InputChip, 'Omar Zaki'),
        matching: find.byType(Icon),
      ),
    );
    expect(find.byType(InputChip), findsOneWidget);

    await tapShown(tester, find.widgetWithText(FilledButton, 'Send'));
    expect(find.textContaining('Recipients: 1'), findsOneWidget);
    await tester.tap(
      find.descendant(
        of: find.byType(AppDialog),
        matching: find.widgetWithText(FilledButton, 'Send'),
      ),
    );
    await settle(tester);
    final body = fakeApi.sent('POST', _send).single.json;
    expect(body['audience'], 'Selected');
    expect(body['userIds'], [AdminPanelSamples.patientId]);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a group is sent without a list of users', (tester) async {
    await tester.runAsync(signIn);
    await openApp(tester, AdminRoutes.announcePath);
    await tester.enterText(find.byType(TextField).first, 'Hello');
    await tester.enterText(find.byType(TextField).last, 'A message.');
    await tapShown(tester, find.widgetWithText(FilledButton, 'Send'));
    await tester.tap(
      find.descendant(
        of: find.byType(AppDialog),
        matching: find.widgetWithText(FilledButton, 'Send'),
      ),
    );
    await settle(tester);
    expect(
      fakeApi.sent('POST', _send).single.json.containsKey('userIds'),
      isFalse,
    );
  });

  testWidgets('the audit log names an announcement in words', (tester) async {
    fakeApi.on(
      'GET',
      '/api/admin/audit-logs',
      (_) => const FakeResponse.ok({
        'items': [
          {
            'id': 20,
            'occurredAtUtc': '2026-12-06T18:50:00',
            'adminDisplayName': 'System Admin',
            'action': 'NotificationBroadcastSent',
            'newValue': 'All',
          },
          {
            'id': 19,
            'occurredAtUtc': '2026-12-06T10:00:00',
            'adminDisplayName': 'System Admin',
            'action': 'SettingsMaintenanceChanged',
          },
        ],
      }),
    );
    await tester.runAsync(signIn);
    await openApp(tester, AdminRoutes.auditPath);
    expect(find.text('Announcement sent'), findsWidgets);
    expect(find.text('Sent to: Everyone'), findsOneWidget);
    // One the app does not know yet still reads as words.
    expect(find.text('Settings Maintenance Changed'), findsOneWidget);
    expect(find.text('NotificationBroadcastSent'), findsNothing);
  });
}
