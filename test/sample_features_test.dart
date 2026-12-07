import 'package:flutter_test/flutter_test.dart';
import 'package:roshita/core/utils/service_locator.dart';
import 'package:roshita/features/authentication/domain/repos/auth_repo.dart';
import 'package:roshita/features/authentication/domain/usecases/delete_account_use_case.dart';
import 'package:roshita/features/medication_reminders/domain/entities/reminder.dart';
import 'package:roshita/features/medication_reminders/domain/repos/reminders_repo/reminders_repo.dart';
import 'package:roshita/features/settings/domain/entities/support_requests.dart';
import 'package:roshita/features/settings/domain/usecases/report_issue_use_case.dart';
import 'package:roshita/features/settings/domain/usecases/send_contact_message_use_case.dart';

import 'helpers/fake_api.dart';
import 'helpers/sample_backend.dart';
import 'helpers/test_app.dart';

/// The features the API has no endpoint for must keep working on the device,
/// and must not start sending anything to the server.
void main() {
  setUp(() async {
    await setUpDependencies();
    SampleBackend.install(fakeApi);
    await SampleBackend.signIn(SampleBackend.patientEmail);
    fakeApi.requests.clear();
  });

  test('the support forms send nothing', () async {
    final contact = await getIt<SendContactMessageUseCase>()(
      const ContactMessage(
        name: 'Sara',
        email: 'sara@example.com',
        subject: 'Hello',
        body: 'A message for the support team.',
      ),
    );
    expect(contact.isRight(), isTrue);
    final report = await getIt<ReportIssueUseCase>()(
      category: IssueCategory.other,
      description: 'Something to report.',
    );
    expect(report.isRight(), isTrue);
    expect(fakeApi.requests, isEmpty);
  });

  test(
    'deleting the account removes it on the server and the reminders',
    () async {
      final reminders = getIt<RemindersRepo>();
      await reminders.save(
        const Reminder(id: '', medication: 'Amoxicillin', enabled: true),
      );
      expect(
        (await reminders.getReminders()).getOrElse(() => const []),
        hasLength(1),
      );

      fakeApi.on(
        'DELETE',
        '/api/Auth/delete-account',
        (_) => const FakeResponse.noContent(),
      );
      final deleted = await getIt<DeleteAccountUseCase>()(
        currentPassword: SampleBackend.password,
      );
      expect(deleted.isRight(), isTrue);

      expect(getIt<AuthRepo>().currentUser, isNull);
      expect(fakeApi.sent('DELETE', '/api/Auth/delete-account'), hasLength(1));
      await SampleBackend.signIn(SampleBackend.patientEmail);
      expect(
        (await reminders.getReminders()).getOrElse(() => const []),
        isEmpty,
      );
    },
  );

}
