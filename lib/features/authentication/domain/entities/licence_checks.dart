import 'package:equatable/equatable.dart';

enum CheckResult { passed, failed, notChecked }

/// What was compared between an application and its licence card. Nothing is
/// checked for an account made in the app, since no card is uploaded and no
/// registry is connected.
class LicenceChecks extends Equatable {
  const LicenceChecks({
    this.name = CheckResult.notChecked,
    this.licenceId = CheckResult.notChecked,
    this.registry = CheckResult.notChecked,
    this.expiresOn,
    this.isPhotoBlurry = false,
  });

  /// Whether the name on the card is the applicant's.
  final CheckResult name;
  final CheckResult licenceId;

  /// Whether the professional register lists the licence as active.
  final CheckResult registry;

  /// Null when it could not be read.
  final DateTime? expiresOn;
  final bool isPhotoBlurry;

  /// Whether every check was made and passed. Anything not checked counts
  /// against it.
  bool allPassedAt(DateTime now) =>
      !isPhotoBlurry &&
      name == CheckResult.passed &&
      licenceId == CheckResult.passed &&
      registry == CheckResult.passed &&
      (expiresOn?.isAfter(now) ?? false);

  @override
  List<Object?> get props => [
    name,
    licenceId,
    registry,
    expiresOn,
    isPhotoBlurry,
  ];
}
