import 'package:flutter/material.dart';
import 'package:roshita/core/widgets/app_scaffold.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/pharmacist_safety_view_body.dart';

/// What the server's safety analysis found in a prescription, and what it
/// could not check. Nothing here says a prescription is safe.
class PharmacistSafetyView extends StatelessWidget {
  const PharmacistSafetyView({super.key, required this.prescriptionId});

  final String prescriptionId;

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: PharmacistSafetyViewBody(prescriptionId: prescriptionId),
    );
  }
}
