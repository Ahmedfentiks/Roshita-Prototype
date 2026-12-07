import 'package:flutter/material.dart';
import 'package:roshita/core/widgets/app_scaffold.dart';
import 'package:roshita/features/drug_safety/domain/entities/safety_analysis.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/pharmacist_alert_view_body.dart';

/// One finding of the analysis.
typedef AlertSelection = ({SafetyCheck check, SafetyFinding finding});

/// Why one alert was raised.
class PharmacistAlertView extends StatelessWidget {
  const PharmacistAlertView({
    super.key,
    required this.prescriptionId,
    required this.alert,
  });

  final String prescriptionId;

  final AlertSelection alert;

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: PharmacistAlertViewBody(
        prescriptionId: prescriptionId,
        alert: alert,
      ),
    );
  }
}
