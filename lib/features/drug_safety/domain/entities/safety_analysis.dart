import 'package:equatable/equatable.dart';

enum SafetyCheckType {
  drugInteraction,
  allergy,
  medicalCondition,
  age,
  pregnancy,
  unknown,
}

enum SafetyCheckStatus {
  risksDetected,

  /// Nothing was found. This is not proof that the medications are safe.
  noKnownRiskFound,

  /// The check could not be finished, so finding nothing means nothing.
  couldNotComplete,
  notApplicable,
}

enum SafetyFindingType {
  knownInteraction,
  exactAllergyMatch,
  possibleAllergyMatch,
  sourceTextMention,
  unknown,
}

class AffectedDrug extends Equatable {
  const AffectedDrug({required this.name, this.drugBankId});

  final String name;
  final String? drugBankId;

  @override
  List<Object?> get props => [name, drugBankId];
}

class SafetyFinding extends Equatable {
  const SafetyFinding({
    required this.type,
    required this.explanation,
    this.affectedDrugs = const [],
    this.severity,
    this.patientReportedSeverity,
    this.patientFactor,
    this.source,
  });

  final SafetyFindingType type;
  final String explanation;
  final List<AffectedDrug> affectedDrugs;
  final String? severity;

  /// How severe the patient said an allergy is.
  final String? patientReportedSeverity;

  /// The allergy or condition the finding is about.
  final String? patientFactor;

  /// Such as "DrugBank".
  final String? source;

  @override
  List<Object?> get props => [
    type,
    explanation,
    affectedDrugs,
    severity,
    patientReportedSeverity,
    patientFactor,
    source,
  ];
}

class SafetyCheck extends Equatable {
  const SafetyCheck({
    required this.type,
    required this.status,
    required this.isComplete,
    this.findings = const [],
    this.missingInformation = const [],
    this.limitations = const [],
  });

  final SafetyCheckType type;
  final SafetyCheckStatus status;
  final bool isComplete;
  final List<SafetyFinding> findings;

  /// What the patient's record lacks for this check.
  final List<String> missingInformation;
  final List<String> limitations;

  @override
  List<Object?> get props => [
    type,
    status,
    isComplete,
    findings,
    missingInformation,
    limitations,
  ];
}

/// The server's safety engine on one prescription. It supports decisions and
/// always says what it could not check.
class SafetyAnalysis extends Equatable {
  const SafetyAnalysis({
    required this.prescriptionId,
    required this.analyzedAt,
    required this.hasDetectedRisks,
    required this.allChecksCompleted,
    required this.checks,
    required this.disclaimer,
  });

  final String prescriptionId;
  final DateTime analyzedAt;
  final bool hasDetectedRisks;
  final bool allChecksCompleted;
  final List<SafetyCheck> checks;
  final String disclaimer;

  @override
  List<Object?> get props => [
    prescriptionId,
    analyzedAt,
    hasDetectedRisks,
    allChecksCompleted,
    checks,
    disclaimer,
  ];
}
