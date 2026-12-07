import 'package:flutter/material.dart';
import 'package:roshita/core/widgets/app_scaffold.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/patient_access_view_body.dart';

/// Where this pharmacist stands with one patient, and the next step: ask, wait,
/// ask again or open the profile.
class PatientAccessView extends StatelessWidget {
  const PatientAccessView({super.key, required this.requestedAt});

  /// When a request was sent from here, if one was.
  final DateTime? Function(String patientId) requestedAt;

  @override
  Widget build(BuildContext context) {
    return AppScaffold(body: PatientAccessViewBody(requestedAt: requestedAt));
  }
}
