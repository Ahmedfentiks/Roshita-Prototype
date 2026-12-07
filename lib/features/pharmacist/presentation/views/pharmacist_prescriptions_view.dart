import 'package:flutter/material.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/pharmacist_prescriptions_view_body.dart';

/// The prescriptions this pharmacist recorded.
class PharmacistPrescriptionsView extends StatelessWidget {
  const PharmacistPrescriptionsView({super.key, this.onBack});

  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return PharmacistPrescriptionsViewBody(onBack: onBack);
  }
}
