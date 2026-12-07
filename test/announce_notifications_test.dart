import 'package:flutter_test/flutter_test.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/core/utils/service_locator.dart';
import 'package:roshita/features/notifications/domain/entities/push_message.dart';
import 'package:roshita/features/notifications/domain/repos/inbox_repo/inbox_repo.dart';
import 'package:roshita/features/notifications/presentation/views/widgets/announce_notifications.dart';
import 'package:roshita/features/onboarding/domain/repos/onboarding_repo.dart';

import 'helpers/fake_api.dart';
import 'helpers/sample_backend.dart';
import 'helpers/screen_actions.dart';
import 'helpers/test_app.dart';

Map<String, Object?> _item(int id, {bool read = false}) => {
  'id': id,
  'type': 'PrescriptionCreated',
  'createdAt': '2026-12-07T09:00:00',
  'isRead': read,
  'relatedEntityType': 'Prescription',
  'relatedEntityId': '31',
};

/// What the server's inbox holds.
var _inbox = <Map<String, Object?>>[];

void main() {
  setUp(() async {
    await setUpDependencies();
    SampleBackend.install(fakeApi);
    await getIt<OnboardingRepo>().complete();
    _inbox = [_item(1)];
    fakeApi.on(
      'GET',
      '/api/notifications',
      (_) => FakeResponse.ok({'results': _inbox}),
    );
  });

  Future<List<String>> take() async =>
      (await getIt<InboxRepo>().takeUnannounced())
          .getOrElse(() => throw 'inbox')
          .map((item) => item.id)
          .toList();

  group('what is new', () {
    setUp(() => SampleBackend.signIn(SampleBackend.patientEmail));

    test('is nothing the first time, then only what arrived since', () async {
      expect(await take(), isEmpty);
      expect(await take(), isEmpty);
      _inbox = [_item(3), _item(2), _item(1)];
      expect(await take(), ['server:2', 'server:3']);
      expect(await take(), isEmpty);
    });

    test('leaves out what was read, and what came as a push', () async {
      await take();
      _inbox = [_item(3, read: true), _item(2), _item(1)];
      await getIt<InboxRepo>().markAnnounced('2');
      expect(await take(), isEmpty);
    });
  });

  testWidgets('a push that arrives while the app is open goes to the phone, '
      'and tapping it opens the inbox', (tester) async {
    await tester.runAsync(
      () => SampleBackend.signIn(SampleBackend.patientEmail),
    );
    await openApp(tester, AppRouter.homePath);
    fakePush.receive(
      const PushMessage(
        notificationId: '5',
        title: 'New prescription',
        body: 'A prescription was added.',
      ),
    );
    await settle(tester);
    expect(fakeNotices.shown, [
      (id: '5', title: 'New prescription', body: 'A prescription was added.'),
    ]);
    fakeNotices.tap();
    await settle(tester);
    expect(locationOf(tester), AppRouter.notificationsPath);
  });

  testWidgets('what arrived while offline is announced once the server can be '
      'reached', (tester) async {
    await tester.runAsync(() async {
      await SampleBackend.signIn(SampleBackend.patientEmail);
      await getIt<InboxRepo>().takeUnannounced();
    });
    fakeApi.offline = true;
    await openApp(tester, AppRouter.homePath);
    await tester.pump(AnnounceNotifications.firstCheck);
    await settle(tester);
    expect(fakeNotices.shown, isEmpty);

    // The connection returns, and something was sent meanwhile.
    fakeApi.offline = false;
    _inbox = [_item(2), _item(1)];
    await tester.pump(AnnounceNotifications.every);
    await settle(tester);
    expect(fakeNotices.shown.map((n) => n.id), ['2']);
    expect(fakeNotices.shown.single.title, isNotEmpty);

    // Only once.
    await tester.pump(AnnounceNotifications.every);
    await settle(tester);
    expect(fakeNotices.shown, hasLength(1));
  });

  testWidgets('opening the app online announces nothing old', (tester) async {
    await tester.runAsync(() async {
      await SampleBackend.signIn(SampleBackend.patientEmail);
      await getIt<InboxRepo>().takeUnannounced();
    });
    _inbox = [_item(2), _item(1)];
    await openApp(tester, AppRouter.homePath);
    await tester.pump(AnnounceNotifications.firstCheck);
    await settle(tester);
    // The system showed what was pushed while the app was closed.
    expect(fakeNotices.shown, isEmpty);
  });
}
