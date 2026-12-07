import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/core/errors/guard.dart';
import 'package:roshita/features/settings/data/datasource/local/faq_local.dart';
import 'package:roshita/features/settings/domain/entities/app_preferences.dart';
import 'package:roshita/features/settings/domain/entities/faq.dart';
import 'package:roshita/features/settings/domain/entities/support_requests.dart';
import 'package:roshita/features/settings/domain/repos/support_repo/support_repo.dart';

class SupportRepoImpl implements SupportRepo {
  const SupportRepoImpl({
    required this.faqLocal,
    this.latency = _defaultLatency,
  });

  static const _defaultLatency = Duration(milliseconds: 400);

  final FaqLocal faqLocal;
  final Duration latency;

  @override
  Future<Either<Failure, List<FaqCategory>>> getFaqs(AppLanguage language) =>
      guard(() async => faqLocal.fetch(language));

  // TODO: send these to the support API once it exists. Until then nothing
  // leaves the device.
  @override
  Future<Either<Failure, Unit>> sendMessage(ContactMessage message) =>
      _simulate();

  @override
  Future<Either<Failure, Unit>> reportIssue(IssueReport report) => _simulate();

  Future<Either<Failure, Unit>> _simulate() => guard(() async {
    await Future<void>.delayed(latency);
    return unit;
  });
}
