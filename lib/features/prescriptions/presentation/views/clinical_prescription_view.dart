import 'package:flutter/material.dart';
import 'package:roshita/core/widgets/app_scaffold.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription.dart';
import 'package:roshita/features/prescriptions/presentation/views/widgets/clinical_prescription_view_body.dart';

/// A prescription as a pharmacist or doctor works with it.
class ClinicalPrescriptionView extends StatelessWidget {
  const ClinicalPrescriptionView({
    super.key,
    required this.onBack,
    required this.onSafety,
    this.onDispense,
  });

  final VoidCallback onBack;

  final VoidCallback onSafety;


  /// Offered to pharmacists only.
  final VoidCallback? onDispense;

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: ClinicalPrescriptionViewBody(
        onBack: onBack,
        onSafety: onSafety,
        onDispense: onDispense,
      ),
    );
  }
}
