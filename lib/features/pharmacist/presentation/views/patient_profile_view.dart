import 'package:flutter/material.dart';
import 'package:roshita/core/widgets/app_scaffold.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/patient_profile_view_body.dart';

/// The medical profile of a patient who has approved this pharmacist.
class PatientProfileView extends StatelessWidget {
  const PatientProfileView({super.key, required this.patientId});

  final String patientId;

  @override
  Widget build(BuildContext context) {
    return AppScaffold(body: PatientProfileViewBody(patientId: patientId));
  }
}
