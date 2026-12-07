import 'package:roshita/features/medications/domain/entities/medication.dart';
import 'package:roshita/l10n/app_localizations.dart';

extension DoseLabels on AppLocalizations {
  /// For example "Every 8 hours  •  Oral", as the prescriber wrote it.
  String doseSummary(String frequency, String route) => [
    if (frequency.trim().isNotEmpty) frequency.trim(),
    if (route.trim().isNotEmpty) route.trim(),
  ].join('  •  ');

  /// For example "Take 500 mg, every 8 hours, oral. After meals.".
  String doseInstructions(Medication medication) {
    final extra = medication.instructions?.trim() ?? '';
    final main = takePrescribedDose(
      medication.strength,
      medication.frequency,
      medication.route,
    );
    return extra.isEmpty ? main : '$main $extra';
  }
}
