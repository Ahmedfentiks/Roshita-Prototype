import 'package:flutter/material.dart';
import 'package:roshita/core/widgets/app_scaffold.dart';
import 'package:roshita/features/patient_profile/domain/repos/pharmacist_access_repo/pharmacist_access_repo.dart';
import 'package:roshita/features/patient_profile/presentation/views/widgets/pharmacist_access_view_body.dart';

/// Pharmacists asking to read the patient's profile, and those who may.
class PharmacistAccessView extends StatelessWidget {
  const PharmacistAccessView({super.key, required this.access});

  final PharmacistAccessRepo access;

  @override
  Widget build(BuildContext context) {
    return AppScaffold(body: PharmacistAccessViewBody(access: access));
  }
}
