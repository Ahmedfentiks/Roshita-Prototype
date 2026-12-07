import 'package:roshita/core/utils/network/api_client.dart';
import 'package:roshita/core/utils/network/json_utils.dart';
import 'package:roshita/features/drug_safety/domain/entities/safety_analysis.dart';

class SafetyAnalysisRemote {
  const SafetyAnalysisRemote({required this.apiClient});

  final ApiClient apiClient;

  Future<SafetyAnalysis> analyze(String prescriptionId) async {
    final json = Json.map(
      await apiClient.get('/api/prescriptions/$prescriptionId/safety-analysis'),
    );
    return SafetyAnalysis(
      prescriptionId: Json.id(json['prescriptionId'] ?? prescriptionId),
      analyzedAt: Json.utcOrNull(json['analyzedAt']) ?? DateTime.now().toUtc(),
      hasDetectedRisks: json['hasDetectedRisks'] as bool? ?? false,
      allChecksCompleted: json['allChecksCompleted'] as bool? ?? false,
      disclaimer: json['disclaimer'] as String? ?? '',
      checks: [for (final check in Json.list(json['checks'])) _check(check)],
    );
  }

  static SafetyCheck _check(Map<String, dynamic> json) => SafetyCheck(
    type: switch ('${json['checkType']}'.toLowerCase()) {
      'druginteraction' => SafetyCheckType.drugInteraction,
      'allergy' => SafetyCheckType.allergy,
      'medicalcondition' => SafetyCheckType.medicalCondition,
      'age' => SafetyCheckType.age,
      'pregnancy' => SafetyCheckType.pregnancy,
      _ => SafetyCheckType.unknown,
    },
    status: switch ('${json['status']}'.toLowerCase()) {
      'risksdetected' => SafetyCheckStatus.risksDetected,
      'noknownriskfound' => SafetyCheckStatus.noKnownRiskFound,
      'notapplicable' => SafetyCheckStatus.notApplicable,
      // Anything unexpected is treated as unchecked, never as safe.
      _ => SafetyCheckStatus.couldNotComplete,
    },
    isComplete: json['isComplete'] as bool? ?? false,
    missingInformation: Json.strings(json['missingInformation']),
    limitations: Json.strings(json['limitations']),
    findings: [
      for (final finding in Json.list(json['findings']))
        SafetyFinding(
          type: switch ('${finding['findingType']}'.toLowerCase()) {
            'knowninteraction' => SafetyFindingType.knownInteraction,
            'exactallergymatch' => SafetyFindingType.exactAllergyMatch,
            'possibleallergymatch' => SafetyFindingType.possibleAllergyMatch,
            'sourcetextmention' => SafetyFindingType.sourceTextMention,
            _ => SafetyFindingType.unknown,
          },
          explanation: finding['explanation'] as String? ?? '',
          severity: finding['severity'] as String?,
          patientReportedSeverity:
              finding['patientReportedSeverity'] as String?,
          patientFactor: finding['patientFactor'] as String?,
          source: finding['source'] as String?,
          affectedDrugs: [
            for (final drug in Json.list(finding['affectedDrugs']))
              AffectedDrug(
                name: drug['name'] as String? ?? '',
                drugBankId: drug['drugBankId'] as String?,
              ),
          ],
        ),
    ],
  );
}
