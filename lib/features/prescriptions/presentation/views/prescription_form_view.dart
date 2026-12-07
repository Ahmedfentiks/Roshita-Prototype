import 'package:flutter/material.dart';
import 'package:roshita/core/widgets/app_scaffold.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription_draft.dart';
import 'package:roshita/features/prescriptions/presentation/views/widgets/prescription_form_view_body.dart';

/// A pharmacist records a prescription the patient brought, finding them by
/// email and date of birth.
class PrescriptionFormView extends StatelessWidget {
  const PrescriptionFormView({
    super.key,
    required this.onCreated,
    required this.onBack,
    this.linkedPatient,
  });

  /// A patient a pharmacist found by ID or QR code. Their email and date of
  /// birth are then not asked for.
  final ({String id, String name})? linkedPatient;

  final ValueChanged<Prescription> onCreated;

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: PrescriptionFormViewBody(
        onCreated: onCreated,
        onBack: onBack,
        linkedPatient: linkedPatient,
      ),
    );
  }
}
