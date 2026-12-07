import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/settings/domain/entities/support_requests.dart';
import 'package:roshita/l10n/app_localizations.dart';

extension SupportErrorMessage on AppLocalizations {
  String supportFailureMessage(Failure failure) {
    if (failure is! SupportFailure) return somethingWentWrong;
    return switch (failure.error) {
      SupportError.requiredFields => errorRequiredFields,
      SupportError.invalidEmail => errorInvalidEmail,
    };
  }
}
