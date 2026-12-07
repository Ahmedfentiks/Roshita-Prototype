import 'package:flutter/material.dart';
import 'package:roshita/core/widgets/app_scaffold.dart';
import 'package:roshita/features/drug_safety/presentation/views/widgets/safety_analysis_view_body.dart';

/// The server's safety analysis of one prescription, for every role. Finding
/// nothing is never shown as safe: each check says whether it could finish.
class SafetyAnalysisView extends StatelessWidget {
  const SafetyAnalysisView({super.key, required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return AppScaffold(body: SafetyAnalysisViewBody(onBack: onBack));
  }
}
