import 'package:flutter/material.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/pharmacist_patients_view_body.dart';

/// Patients who have approved this pharmacist.
class PharmacistPatientsView extends StatelessWidget {
  const PharmacistPatientsView({super.key, this.onBack});

  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return PharmacistPatientsViewBody(onBack: onBack);
  }
}
