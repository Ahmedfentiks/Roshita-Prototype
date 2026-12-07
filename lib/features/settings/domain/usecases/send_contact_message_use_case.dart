import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/core/utils/validators.dart';
import 'package:roshita/features/settings/domain/entities/support_requests.dart';
import 'package:roshita/features/settings/domain/repos/support_repo/support_repo.dart';

class SendContactMessageUseCase {
  const SendContactMessageUseCase({required this.supportRepo});

  final SupportRepo supportRepo;

  Future<Either<Failure, Unit>> call(ContactMessage message) async {
    final fields = [message.name, message.email, message.subject, message.body];
    if (fields.any((field) => field.trim().isEmpty)) {
      return left(SupportFailure(SupportError.requiredFields));
    }
    if (!Validators.isValidEmail(message.email)) {
      return left(SupportFailure(SupportError.invalidEmail));
    }
    return supportRepo.sendMessage(message);
  }
}
