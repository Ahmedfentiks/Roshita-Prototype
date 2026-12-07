import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:roshita/core/utils/role_routes/admin_routes.dart';
import 'package:roshita/core/utils/role_routes/pharmacist_routes.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/core/utils/service_locator.dart';
import 'package:roshita/core/widgets/app_switch.dart';
import 'package:roshita/features/medication_reminders/domain/entities/alarm_event.dart';
import 'package:roshita/features/medication_reminders/domain/entities/reminder.dart';
import 'package:roshita/features/medication_reminders/domain/repos/reminders_repo/reminders_repo.dart';
import 'package:roshita/features/medication_reminders/domain/usecases/save_reminder_use_case.dart';
import 'package:roshita/features/onboarding/domain/repos/onboarding_repo.dart';
import 'package:roshita/features/settings/domain/entities/app_preferences.dart';
import 'package:roshita/features/settings/domain/repos/settings_repo/settings_repo.dart';

import 'helpers/fake_api.dart';
import 'helpers/sample_backend.dart';
import 'helpers/screen_actions.dart';
import 'helpers/test_app.dart';

const _smallPhone = Size(320, 568);

Future<void> _signIn(WidgetTester tester, String email) =>
    tester.runAsync(() => SampleBackend.signIn(email));

Future<void> _enter(WidgetTester tester, int field, String text) async {
  await tester.enterText(find.byType(TextField).at(field), text);
  await tester.pump();
}

void main() {
  setUp(() async {
    await setUpDependencies();
    SampleBackend.install(fakeApi);
    await getIt<OnboardingRepo>().complete();
  });

  group('patient', () {
    testWidgets('logs in and sees today, prescriptions and the access code', (
      tester,
    ) async {
      await openApp(tester, AppRouter.loginPath);
      await _enter(tester, 0, SampleBackend.patientEmail);
      await _enter(tester, 1, SampleBackend.password);
      await tapText(tester, 'Log In');

      expect(locationOf(tester), AppRouter.homePath);
      expect(find.textContaining('Sara'), findsWidgets);
      expect(find.text('0/0'), findsOneWidget);

      await tapText(tester, 'Prescriptions');
      await tapShown(tester, find.text('Lina Hassan'));
      expect(locationOf(tester), AppRouter.prescriptionPath('31'));
      await reveal(tester, find.text('K7M3 QX9T B2HP'));
      expect(find.text('K7M3 QX9T B2HP'), findsOneWidget);

      await tapText(tester, 'Medication Safety Check');
      expect(find.text('Allergies'), findsOneWidget);
      expect(find.text('Not checked'), findsOneWidget);
      expect(find.text('Risks found'), findsOneWidget);
    });

    testWidgets('a wrong password is explained and nothing is kept', (
      tester,
    ) async {
      await openApp(tester, AppRouter.loginPath);
      await _enter(tester, 0, SampleBackend.patientEmail);
      await _enter(tester, 1, 'Wrong123!');
      await tapText(tester, 'Log In');
      expect(locationOf(tester), AppRouter.loginPath);
      expect(
        find.text('Incorrect password. Please try again.'),
        findsOneWidget,
      );
      expect(fakeTokens.current, isNull);
    });

    testWidgets('an unverified email can ask for a new link', (tester) async {
      fakeApi.on(
        'POST',
        '/api/Auth/resend-confirmation',
        (_) => const FakeResponse.ok({'message': 'Sent.'}),
      );
      await openApp(tester, AppRouter.loginPath);
      await _enter(tester, 0, SampleBackend.unverifiedEmail);
      await _enter(tester, 1, SampleBackend.password);
      await tapText(tester, 'Log In');
      await tapText(tester, 'Resend Verification Email');
      expect(locationOf(tester), AppRouter.checkEmailPath);
      await tapText(tester, 'Resend link');
      expect(
        fakeApi.sent('POST', '/api/Auth/resend-confirmation'),
        hasLength(1),
      );
    });

    testWidgets('signing up leads to checking the inbox, without a session', (
      tester,
    ) async {
      fakeApi.on(
        'POST',
        '/api/Auth/register/patient',
        (request) => FakeResponse.created({
          'userId': 'new',
          'fullName': request.json['fullName'],
          'email': request.json['email'],
          'roles': ['Patient'],
          'requiresEmailConfirmation': true,
          'verificationEmailSent': true,
          'message': 'Registration successful.',
        }),
      );
      await openApp(tester, AppRouter.signUpPath);
      await _enter(tester, 0, 'Sara Ahmed');
      await _enter(tester, 1, 'sara@example.com');
      await _enter(tester, 2, SampleBackend.password);
      await tapShown(tester, find.byType(Checkbox).last);
      await tapText(tester, 'Create Account');

      expect(locationOf(tester), AppRouter.checkEmailPath);
      expect(find.textContaining('sara@example.com'), findsOneWidget);
      expect(fakeTokens.current, isNull);
    });

    testWidgets('adds a reminder, which is scheduled, and turns it off', (
      tester,
    ) async {
      await _signIn(tester, SampleBackend.patientEmail);
      await openApp(tester, AppRouter.remindersPath);
      expect(find.textContaining('No reminders yet'), findsOneWidget);

      await tapText(tester, 'Add Reminder');
      expect(locationOf(tester), AppRouter.newReminderPath);
      await _enter(tester, 0, 'Amoxicillin 500 mg');
      await _enter(tester, 1, '1 capsule');
      // Without times it is kept as needed.
      await tapText(tester, 'Save Reminder');

      expect(locationOf(tester), AppRouter.remindersPath);
      expect(find.text('Amoxicillin 500 mg'), findsOneWidget);
      expect(fakeScheduler.scheduled, isEmpty);

      // A reminder with times, saved through the same rules.
      await tester.runAsync(() async {
        final saved = (await getIt<RemindersRepo>().getReminders())
            .getOrElse(() => const [])
            .single;
        await getIt<SaveReminderUseCase>()(
          saved.copyWith(times: [8 * 60, 20 * 60]),
        );
      });
      await openApp(tester, AppRouter.remindersPath);
      expect(fakeScheduler.scheduled.single.times, [8 * 60, 20 * 60]);

      await tester.tap(find.byType(AppSwitch));
      await settle(tester);
      expect(fakeScheduler.scheduled, isEmpty);
    });

    testWidgets('editing a reminder adds a time with the clock', (
      tester,
    ) async {
      await _signIn(tester, SampleBackend.patientEmail);
      await tester.runAsync(
        () => getIt<SaveReminderUseCase>()(
          const Reminder(
            id: '',
            medication: 'Vitamin D3',
            times: [9 * 60],
            enabled: true,
          ),
        ),
      );
      await openApp(tester, AppRouter.reminderPath('1'));
      expect(find.text('Edit Reminder'), findsOneWidget);
      await tapText(tester, 'Add a Time');
      expect(find.byType(TimePickerDialog), findsOneWidget);
      // The picker opens on the last time. Choosing 9:00 again keeps a
      // single 9:00 rather than adding a duplicate.
      await tester.tap(find.text('OK'));
      await settle(tester);
      await tapText(tester, 'Save Reminder');
      expect(fakeScheduler.scheduled.single.medication, 'Vitamin D3');
      expect(fakeScheduler.scheduled.single.times, [9 * 60]);
    });
  });

  testWidgets(
    'a ringing reminder opens the alarm screen, and "Taken" ends it',
    (tester) async {
      await _signIn(tester, SampleBackend.patientEmail);
      await tester.runAsync(
        () => getIt<SaveReminderUseCase>()(
          const Reminder(
            id: '',
            medication: 'Amoxicillin 500 mg',
            dose: '1 capsule',
            times: [8 * 60],
            enabled: true,
          ),
        ),
      );
      await openApp(tester, AppRouter.homePath);
      fakeScheduler.ring(const AlarmEvent(reminderId: '1', minutes: 8 * 60));
      await settle(tester);

      expect(locationOf(tester), AppRouter.alarmPath);
      expect(find.text('Amoxicillin 500 mg'), findsOneWidget);
      expect(find.text('Snooze'), findsOneWidget);
      await tapText(tester, 'Mark as Taken');
      // It says what comes next, and "Done" ends it.
      expect(locationOf(tester), AppRouter.alarmPath);
      expect(find.text('Dose taken'), findsOneWidget);
      expect(find.text('Next dose of Amoxicillin 500 mg'), findsOneWidget);
      expect(fakeScheduler.stopped.single, ('1', 8 * 60));
      await tapText(tester, 'Done');
      expect(locationOf(tester), AppRouter.homePath);
    },
  );

  group('pharmacist', () {
    setUp(() {
      fakeApi
        ..on('POST', '/api/prescriptions/open', (request) {
          return request.json['accessCode'] == 'K7M3QX9TB2HP'
              ? FakeResponse.ok(SampleBackend.prescription(accessCode: null))
              : FakeResponse.error(
                  404,
                  'No active prescription matches this access code.',
                );
        })
        ..on(
          'POST',
          '/api/prescriptions/:id/dispensings',
          (_) => FakeResponse.created({
            'id': 1,
            'prescriptionId': 31,
            'pharmacistName': 'Omar Khaled',
            'dispensedAt': '2026-11-29T11:00:00Z',
            'items': [
              {
                'prescriptionItemId': 77,
                'prescribedDrugName': 'Amoxicillin',
                'quantity': 21,
              },
            ],
          }),
        );
    });

    testWidgets('opens a prescription by its code and dispenses it', (
      tester,
    ) async {
      await _signIn(tester, SampleBackend.pharmacistEmail);
      await openApp(tester, PharmacistRoutes.homePath);
      await tapText(tester, 'Prescriptions');
      await tapText(tester, 'Open Prescription');
      expect(locationOf(tester), PharmacistRoutes.openPath);

      await _enter(tester, 0, 'AAAAAAAAAAAA');
      await tapShown(
        tester,
        find.widgetWithText(FilledButton, 'Open Prescription'),
      );
      expect(
        find.text('No active prescription matches this access code.'),
        findsOneWidget,
      );

      await _enter(tester, 0, 'k7m3 qx9t b2hp');
      await tapShown(
        tester,
        find.widgetWithText(FilledButton, 'Open Prescription'),
      );
      expect(locationOf(tester), PharmacistRoutes.prescriptionPath('31'));
      expect(find.text('Amoxicillin'), findsWidgets);

      await tapText(tester, 'Dispense');
      expect(locationOf(tester), PharmacistRoutes.dispensePath('31'));
      await tapShown(tester, find.widgetWithText(FilledButton, 'Dispense'));
      final sent = fakeApi.sent('POST', '/api/prescriptions/31/dispensings');
      expect(sent.single.json['items'], [
        {
          'prescriptionItemId': 77,
          'quantity': 21.0,
          'alternativeSuggestionId': null,
        },
      ]);
    });


    testWidgets('scans the access code QR', (tester) async {
      await _signIn(tester, SampleBackend.pharmacistEmail);
      await openApp(tester, PharmacistRoutes.openPath);
      await tapText(tester, 'Scan Access Code');
      expect(locationOf(tester), PharmacistRoutes.scanCodePath);
    });
  });

  group('doctor', () {
  });

  group('administrator', () {
    testWidgets('sees the licences waiting for review', (tester) async {
      await _signIn(tester, SampleBackend.adminEmail);
      await openApp(tester, AdminRoutes.homePath);
      await tapText(tester, 'Verify');
      expect(find.text('Hany Saleh'), findsOneWidget);
    });
  });

  group('screens fit', () {
    final screens = <String, (String, String)>{
      'login': ('', AppRouter.loginPath),
      'sign up': ('', AppRouter.signUpPath),
      'forgot password': ('', AppRouter.forgotPasswordPath),
      'patient home': (SampleBackend.patientEmail, AppRouter.homePath),
      'reminders': (SampleBackend.patientEmail, AppRouter.remindersPath),
      'new reminder': (SampleBackend.patientEmail, AppRouter.newReminderPath),
      'prescription': (
        SampleBackend.patientEmail,
        AppRouter.prescriptionPath('31'),
      ),
      'safety': (
        SampleBackend.patientEmail,
        AppRouter.prescriptionSafetyPath('31'),
      ),
      'account settings': (
        SampleBackend.patientEmail,
        AppRouter.accountSettingsPath,
      ),
      'pharmacist home': (
        SampleBackend.pharmacistEmail,
        PharmacistRoutes.homePath,
      ),
      'record prescription': (
        SampleBackend.pharmacistEmail,
        PharmacistRoutes.recordPath,
      ),
      'pharmacist prescription': (
        SampleBackend.pharmacistEmail,
        PharmacistRoutes.prescriptionPath('31'),
      ),
      'patient search': (SampleBackend.patientEmail, AppRouter.searchPath),
      'patient drug': (
        SampleBackend.patientEmail,
        AppRouter.drugPath('DB01060'),
      ),
    };

    for (final MapEntry(key: name, value: (email, path)) in screens.entries) {
      for (final (label, size, theme, language) in [
        ('small', _smallPhone, AppThemeChoice.light, AppLanguage.en),
        ('dark Arabic', phone, AppThemeChoice.dark, AppLanguage.ar),
      ]) {
        testWidgets('$name, $label', (tester) async {
          await getIt<SettingsRepo>().savePreferences(
            AppPreferences(theme: theme, language: language),
          );
          if (email.isNotEmpty) await _signIn(tester, email);
          await openApp(tester, path, size: size);
          await scrollThrough(tester);
          expect(tester.takeException(), isNull);
        });
      }
    }

    testWidgets('large text on the reminders screen', (tester) async {
      await _signIn(tester, SampleBackend.patientEmail);
      tester.platformDispatcher.textScaleFactorTestValue = 1.6;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await openApp(tester, AppRouter.remindersPath, size: _smallPhone);
      expect(tester.takeException(), isNull);
    });
  });
}
