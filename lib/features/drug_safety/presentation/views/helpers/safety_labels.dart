import 'package:roshita/core/utils/theme/status_colors.dart';
import 'package:roshita/features/drug_safety/domain/entities/safety_analysis.dart';
import 'package:roshita/l10n/app_localizations.dart';

/// An unfinished check never reads as safe.
StatusTone safetyTone(SafetyCheckStatus status) => switch (status) {
  SafetyCheckStatus.risksDetected => StatusTone.critical,
  SafetyCheckStatus.noKnownRiskFound => StatusTone.safe,
  SafetyCheckStatus.couldNotComplete => StatusTone.missing,
  SafetyCheckStatus.notApplicable => StatusTone.minor,
};

extension SafetyLabels on AppLocalizations {
  String safetyCheckLabel(SafetyCheckType type) => switch (type) {
    SafetyCheckType.drugInteraction => checkDrugInteraction,
    SafetyCheckType.allergy => checkAllergy,
    SafetyCheckType.medicalCondition => checkMedicalCondition,
    SafetyCheckType.age => checkAge,
    SafetyCheckType.pregnancy => checkPregnancy,
    SafetyCheckType.unknown => checkOther,
  };

  String safetyStatusLabel(SafetyCheckStatus status) => switch (status) {
    SafetyCheckStatus.risksDetected => statusRisksDetected,
    SafetyCheckStatus.noKnownRiskFound => statusNoKnownRisk,
    SafetyCheckStatus.couldNotComplete => statusCouldNotComplete,
    SafetyCheckStatus.notApplicable => statusNotApplicable,
  };

  String findingLabel(SafetyFindingType type) => switch (type) {
    SafetyFindingType.knownInteraction => findingKnownInteraction,
    SafetyFindingType.exactAllergyMatch => findingExactAllergy,
    SafetyFindingType.possibleAllergyMatch => findingPossibleAllergy,
    SafetyFindingType.sourceTextMention => findingSourceMention,
    SafetyFindingType.unknown => findingOther,
  };
}
