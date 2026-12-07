import 'package:roshita/core/manager/submission/submission_cubit.dart';
import 'package:roshita/features/settings/domain/entities/support_requests.dart';
import 'package:roshita/features/settings/domain/usecases/send_contact_message_use_case.dart';

class ContactCubit extends SubmissionCubit {
  ContactCubit({required this.sendContactMessageUseCase});

  final SendContactMessageUseCase sendContactMessageUseCase;

  Future<void> send(ContactMessage message) =>
      run(() => sendContactMessageUseCase(message));
}
