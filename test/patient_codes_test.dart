import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:roshita/core/utils/role_routes/pharmacist_routes.dart';
import 'package:roshita/core/utils/service_locator.dart';
import 'package:roshita/core/utils/theme/app_theme.dart';
import 'package:roshita/features/onboarding/domain/repos/onboarding_repo.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/patient_identity.dart';
import 'package:roshita/l10n/app_localizations.dart';

import 'helpers/fake_api.dart';
import 'helpers/sample_backend.dart';
import 'helpers/screen_actions.dart';
import 'helpers/test_app.dart';

const _patient = '6f1c2a4e-8d3b-4c1f-9a7e-2b5d8c0e1f34';

/// What the clipboard was last given.
String? _copied;

void _watchClipboard(WidgetTester tester) {
  _copied = null;
  tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
    SystemChannels.platform,
    (call) async {
      if (call.method == 'Clipboard.setData') {
        _copied = (call.arguments as Map)['text'] as String?;
      }
      return null;
    },
  );
  addTearDown(
    () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      null,
    ),
  );
}

Widget _app(Widget child, {Locale locale = const Locale('en')}) => MaterialApp(
  theme: AppTheme.light,
  locale: locale,
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: Scaffold(body: child),
);

void main() {
  setUp(() async {
    await setUpDependencies();
    SampleBackend.install(fakeApi);
    await getIt<OnboardingRepo>().complete();
  });

  group('a patient ID shown to a doctor or a pharmacist', () {


    testWidgets('is copied on the pharmacist cards too', (tester) async {
      _watchClipboard(tester);
      await tester.pumpWidget(
        _app(
          const PatientIdentity(
            name: 'Sara Ahmed',
            lines: [_patient],
            copyValue: _patient,
          ),
        ),
      );
      await tester.tap(find.byTooltip('Copy ID'));
      await tester.pump();
      expect(_copied, _patient);
    });

  });

  group('the screens', () {
    setUp(() {
      fakeApi
        ..on(
          'GET',
          '/api/pharmacists/patients/$_patient/profile',
          (_) => FakeResponse.ok({
            'patientId': _patient,
            'fullName': 'Sara Ahmed',
            'approvedAt': '2026-11-28T10:05:00',
            'profile': SampleBackend.profile(),
          }),
        )
        ..on(
          'GET',
          '/api/pharmacists/patients/$_patient/prescriptions',
          (_) => FakeResponse.ok({
            'pageNumber': 1,
            'pageSize': 100,
            'totalCount': 0,
            'results': <Object>[],
          }),
        );
    });

    testWidgets('show a pharmacist the patient ID, to copy', (tester) async {
      _watchClipboard(tester);
      await tester.runAsync(
        () => SampleBackend.signIn(SampleBackend.pharmacistEmail),
      );
      await openApp(tester, PharmacistRoutes.patientPath(_patient));
      expect(find.text('Sara Ahmed'), findsWidgets);
      expect(find.textContaining(_patient), findsOneWidget);
      expect(find.textContaining('Approved on'), findsOneWidget);

      await tester.tap(find.byTooltip('Copy ID'));
      await tester.pump();
      expect(_copied, _patient);
      expect(find.text('ID copied.'), findsOneWidget);
    });

    testWidgets('keep the profile header on a small phone', (tester) async {
      await tester.runAsync(
        () => SampleBackend.signIn(SampleBackend.pharmacistEmail),
      );
      await openApp(
        tester,
        PharmacistRoutes.patientPath(_patient),
        size: const Size(320, 568),
      );
      expect(tester.takeException(), isNull);
      expect(find.byTooltip('Copy ID'), findsOneWidget);
    });

    for (final (role, email, path) in [
      (
        'pharmacist',
        SampleBackend.pharmacistEmail,
        PharmacistRoutes.prescriptionPath('31'),
      ),
    ]) {
      testWidgets('do not show a $role the prescription access code', (
        tester,
      ) async {
        await tester.runAsync(() => SampleBackend.signIn(email));
        await openApp(tester, path);
        await scrollThrough(tester);
        expect(find.text('Access Code'), findsNothing);
        expect(find.text('K7M3 QX9T B2HP'), findsNothing);
        expect(find.text('Copy Code'), findsNothing);
        expect(find.text('Amoxicillin'), findsWidgets);
      });
    }
  });
}
