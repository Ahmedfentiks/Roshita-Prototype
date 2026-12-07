import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:roshita/core/utils/role_routes/pharmacist_routes.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/core/utils/service_locator.dart';
import 'package:roshita/features/notifications/domain/entities/app_notification.dart';
import 'package:roshita/features/notifications/domain/entities/notification_feed.dart';
import 'package:roshita/features/notifications/domain/repos/notifications_repo/notifications_repo.dart';
import 'package:roshita/features/notifications/domain/usecases/get_notifications_use_case.dart';
import 'package:roshita/features/notifications/domain/usecases/update_notifications_use_case.dart';
import 'package:roshita/features/notifications/presentation/views/widgets/notification_card.dart';
import 'package:roshita/features/notifications/presentation/views/widgets/notification_menu_button.dart';
import 'package:roshita/features/onboarding/domain/repos/onboarding_repo.dart';
import 'package:roshita/features/settings/domain/entities/app_preferences.dart';
import 'package:roshita/features/settings/domain/repos/settings_repo/settings_repo.dart';

import 'helpers/fake_api.dart';
import 'helpers/sample_backend.dart';
import 'helpers/screen_actions.dart';
import 'helpers/test_app.dart';

const _links = '/api/doctor-patient-relationships';
const _accessRequests = '/api/patients/me/access-requests';
const _myPrescriptions = '/api/prescriptions/my';
const _toReview = '/api/alternative-suggestions/pending-review';
const _referrals = '/api/alternative-suggestions/created-by-me';
const _approvedPatients = '/api/pharmacists/me/patients';

/// A server time [hours] ago.
String _ago(int hours) =>
    DateTime.now().toUtc().subtract(Duration(hours: hours)).toIso8601String();

void _get(String path, Object body) =>
    fakeApi.on('GET', path, (_) => FakeResponse.ok(body));

void _fail(String path) => fakeApi.on(
  'GET',
  path,
  (_) => FakeResponse.error(500, 'An unexpected error occurred.'),
);

Map<String, Object> _page(List<Object> results) => {
  'pageNumber': 1,
  'pageSize': 100,
  'totalCount': results.length,
  'results': results,
};

Map<String, dynamic> _link(
  int id,
  String requestedBy, {
  String status = 'Active',
  required int hours,
  String? patientName = 'Sara Ahmed',
}) => {
  ...SampleBackend.link(id: id, status: status, requestedBy: requestedBy),
  'patientName': patientName,
  'createdAt': _ago(hours),
  'respondedAt': status == 'Active' ? _ago(hours) : null,
};

Map<String, Object?> _suggestion(int id, String status, {required int hours}) {
  final decided = status != 'Pending';
  return {
    'id': id,
    'prescriptionId': 31,
    'prescriptionItemId': 77,
    'originalDrugName': 'Amoxicillin',
    'proposedDrugName': 'Cefalexin',
    'reason': 'Out of stock',
    'status': status,
    'createdByName': 'Omar Nabil',
    'createdByRole': 'Pharmacist',
    'createdAt': _ago(hours + 1),
    'decidedByName': decided ? 'Lina Hassan' : null,
    'decidedAt': decided ? _ago(hours) : null,
  };
}

Map<String, Object> _accessRequest(int id, {required int hours}) => {
  'requestId': id,
  'pharmacistId': 'pharmacist-$id',
  'pharmacistName': 'Omar Nabil',
  'requestedAt': _ago(hours),
};

/// One of everything a patient can be told.
void _patientNews() {
  _get(_accessRequests, [_accessRequest(5, hours: 1)]);
  _get('/api/patients/me/authorized-pharmacists', []);
  _get('$_links/incoming', [_link(10, 'Doctor', status: 'Pending', hours: 3)]);
  // The one a doctor asked for was accepted by the patient themselves.
  _get('$_links/my-doctors', [
    _link(9, 'Patient', hours: 6),
    _link(11, 'Doctor', hours: 7),
  ]);
  _get(
    _myPrescriptions,
    _page([
      {
        ...SampleBackend.prescription(
          dispensing: 'PartiallyDispensed',
          remaining: 14,
        ),
        'createdAt': _ago(24),
      },
      {
        ...SampleBackend.prescription(id: 33),
        'recordedByRole': 'Pharmacist',
        'createdAt': _ago(5),
      },
      {
        ...SampleBackend.prescription(id: 32, status: 'Cancelled'),
        'cancelledAt': _ago(4),
        'createdAt': _ago(48),
      },
    ]),
  );
  fakeApi.on(
    'GET',
    '/api/prescriptions/:id/dispensings',
    (request) => FakeResponse.ok([
      if (request.params['id'] == '31')
        {
          'id': 9,
          'pharmacistName': 'Omar Nabil',
          'dispensedAt': _ago(2),
          'items': [
            {
              'prescriptionItemId': 77,
              'prescribedDrugName': 'Amoxicillin',
              'quantity': 7,
            },
          ],
        },
    ]),
  );
}


void _pharmacistNews() {
  _get(
    _referrals,
    _page([
      _suggestion(4, 'Approved', hours: 1),
      _suggestion(6, 'Rejected', hours: 3),
      _suggestion(7, 'Pending', hours: 1),
    ]),
  );
  _get(
    _approvedPatients,
    _page([
      {'patientId': '12', 'fullName': 'Sara Ahmed', 'approvedAt': _ago(2)},
    ]),
  );
}

Future<NotificationFeed> _feed() async =>
    (await getIt<GetNotificationsUseCase>()()).getOrElse(
      () => throw StateError('no inbox'),
    );

UpdateNotificationsUseCase get _update => getIt<UpdateNotificationsUseCase>();

/// The menu button of the card with [title].
Finder _menuOf(String title) => find.descendant(
  of: find.ancestor(
    of: find.text(title),
    matching: find.byType(NotificationCard),
  ),
  matching: find.byTooltip('Notification options'),
);

Future<void> _choose(WidgetTester tester, String title, String action) async {
  await tapShown(tester, _menuOf(title));
  await tester.tap(find.text(action));
  await settle(tester);
}

Future<void> _swipe(WidgetTester tester, String title, double across) async {
  await reveal(tester, find.text(title));
  await tester.drag(find.text(title), Offset(across, 0));
  await settle(tester);
}

List<String> _ids(NotificationFeed feed) => [
  for (final item in feed.items) item.id,
];

Future<void> _signInAndOpen(
  WidgetTester tester,
  String email,
  String location, {
  Size size = phone,
}) async {
  await tester.runAsync(() => SampleBackend.signIn(email));
  await openApp(tester, location, size: size);
}

/// Whether the home's bell carries its dot.
bool _bellHasDot(WidgetTester tester) => tester
    .widget<Badge>(
      find.ancestor(
        of: find.byTooltip('Notifications'),
        matching: find.byType(Badge),
      ),
    )
    .isLabelVisible;

Future<void> _tapBell(WidgetTester tester) =>
    tapShown(tester, find.byTooltip('Notifications'));

Future<void> _back(WidgetTester tester) async {
  await tester.binding.handlePopRoute();
  await settle(tester);
}

void main() {
  setUp(() async {
    await setUpDependencies();
    SampleBackend.install(fakeApi);
    await getIt<OnboardingRepo>().complete();
  });

  group('what each account is told', () {



    test('an administrator has no inbox', () async {
      await SampleBackend.signIn(SampleBackend.adminEmail);
      fakeApi.requests.clear();
      expect((await _feed()).items, isEmpty);
      expect(fakeApi.requests, isEmpty);
    });

  });

  group('read and removed', () {
    setUp(() async {
      await SampleBackend.signIn(SampleBackend.pharmacistEmail);
      _pharmacistNews();
    });

    test('reading the inbox marks nothing as read', () async {
      await _feed();
      expect((await _feed()).items.every((item) => item.isNew), isTrue);
    });





    test('the oldest IDs are dropped when there are too many', () async {
      final repo = getIt<NotificationsRepo>();
      await repo.markRead('a', [for (var i = 0; i < 400; i++) 'id$i']);
      await repo.markRead('a', [for (var i = 300; i < 600; i++) 'id$i']);
      final kept = repo.readIds('a');
      expect(kept, hasLength(500));
      expect(kept, isNot(contains('id0')));
      expect(kept, contains('id599'));
    });
  });

  group('when the server cannot be read', () {
    test('what was read is listed, and marked as not everything', () async {
      await SampleBackend.signIn(SampleBackend.patientEmail);
      _patientNews();
      _fail(_accessRequests);
      final feed = await _feed();
      expect(feed.isComplete, isFalse);
      expect(_ids(feed), contains('dispensing:9'));
      expect(_ids(feed), isNot(contains('pharmacist-request:5')));
    });

  });

  group('the bells', () {


    testWidgets('a patient opens what happened', (tester) async {
      _patientNews();
      await _signInAndOpen(
        tester,
        SampleBackend.patientEmail,
        AppRouter.homePath,
      );
      expect(_bellHasDot(tester), isTrue);

      await _tapBell(tester);
      expect(
        find.text('Omar Nabil has requested to access your profile.'),
        findsOneWidget,
      );
      // The two made-up samples are gone.
      expect(find.textContaining('Dr. Ahmed Samir'), findsNothing);
      expect(find.textContaining('Dr. Sara Mohamed'), findsNothing);

      await tapText(tester, 'Prescription Cancelled');
      expect(locationOf(tester), AppRouter.prescriptionPath('32'));
      await _back(tester);

      await tapText(tester, 'Access Requests');
      expect(find.text('Prescription Cancelled'), findsNothing);
      expect(find.text('Access Request'), findsOneWidget);

      // All of them, not only the ones the filter shows.
      await tapText(tester, 'Mark all as read');
      expect(find.text('New'), findsNothing);

      await tapShown(tester, find.byTooltip('Back'));
      expect(locationOf(tester), AppRouter.homePath);
      expect(_bellHasDot(tester), isFalse);
      expect(tester.takeException(), isNull);
    });


    Future<void> openFromHome(WidgetTester tester) async {
      _pharmacistNews();
      await _signInAndOpen(
        tester,
        SampleBackend.pharmacistEmail,
        PharmacistRoutes.homePath,
      );
      await _tapBell(tester);
    }

    Future<void> leave(WidgetTester tester) =>
        tapShown(tester, find.byTooltip('Back'));



    testWidgets('all are read at once', (tester) async {
      await openFromHome(tester);
      await tapText(tester, 'Mark all as read');
      expect(find.text('New'), findsNothing);
      expect(find.text('Mark all as read'), findsNothing);
      await leave(tester);
      expect(_bellHasDot(tester), isFalse);
    });








    for (final (label, size, preferences) in const [
      ('small', Size(320, 640), AppPreferences()),
      ('dark', phone, AppPreferences(theme: AppThemeChoice.dark)),
      (
        'Arabic small',
        Size(320, 640),
        AppPreferences(language: AppLanguage.ar),
      ),
    ]) {
      for (final (role, email, news) in [
        ('patient', SampleBackend.patientEmail, _patientNews),
        ('pharmacist', SampleBackend.pharmacistEmail, _pharmacistNews),
      ]) {
        testWidgets('the $role inbox fits, $label, large text', (tester) async {
          tester.platformDispatcher.textScaleFactorTestValue = 1.3;
          addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
          news();
          await tester.runAsync(
            () => getIt<SettingsRepo>().savePreferences(preferences),
          );
          await _signInAndOpen(
            tester,
            email,
            AppRouter.notificationsPath,
            size: size,
          );
          expect(tester.takeException(), isNull);
          await scrollThrough(tester);
          expect(tester.takeException(), isNull);
        });
      }
    }
  });
}
