import 'package:flutter/material.dart';
import 'package:roshita/core/widgets/app_scaffold.dart';
import 'package:roshita/features/patient_profile/presentation/views/widgets/patient_id_view_body.dart';

/// The two ways others find this patient: the number a doctor types, and the
/// pharmacy ID a pharmacist scans or types. They are not interchangeable.
class PatientIdView extends StatelessWidget {
  /// Reads the pharmacy ID from the surrounding `LoadCubit<String>`.
  const PatientIdView({super.key, required this.patientId});

  /// The patient's number for doctors.
  final String patientId;

  @override
  Widget build(BuildContext context) {
    return AppScaffold(body: PatientIdViewBody(patientId: patientId));
  }
}
