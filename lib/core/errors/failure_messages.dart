import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/core/utils/network/api_exception.dart';
import 'package:roshita/l10n/app_localizations.dart';

extension FailureMessages on AppLocalizations {
  /// What to tell the user about [failure]. The server's own explanation is
  /// shown when it gave one, which is in English.
  String describe(Failure failure) => switch (failure) {
    ServerFailure(:final messages) when messages.isNotEmpty => messages.join(
      '\n',
    ),
    ServerFailure(:final kind) => switch (kind) {
      ApiErrorKind.network => errorNoConnection,
      ApiErrorKind.timeout => errorTimeout,
      ApiErrorKind.unauthorized => errorSessionExpired,
      ApiErrorKind.forbidden => errorForbidden,
      ApiErrorKind.notFound => errorNotFound,
      ApiErrorKind.conflict => errorConflict,
      ApiErrorKind.tooManyRequests => errorTooManyRequests,
      ApiErrorKind.serviceUnavailable => errorServiceUnavailable,
      ApiErrorKind.updateRequired => errorUpdateRequired,
      ApiErrorKind.badRequest ||
      ApiErrorKind.server ||
      ApiErrorKind.unknown => somethingWentWrong,
    },
    _ => somethingWentWrong,
  };
}
