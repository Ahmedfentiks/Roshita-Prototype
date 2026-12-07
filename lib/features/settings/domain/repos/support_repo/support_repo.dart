import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/settings/domain/entities/app_preferences.dart';
import 'package:roshita/features/settings/domain/entities/faq.dart';
import 'package:roshita/features/settings/domain/entities/support_requests.dart';

abstract class SupportRepo {
  Future<Either<Failure, List<FaqCategory>>> getFaqs(AppLanguage language);

  Future<Either<Failure, Unit>> sendMessage(ContactMessage message);

  Future<Either<Failure, Unit>> reportIssue(IssueReport report);
}
