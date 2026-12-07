import 'package:flutter/material.dart';
import 'package:roshita/core/widgets/app_background.dart';
import 'package:roshita/core/widgets/app_scaffold.dart';
import 'package:roshita/features/patient_profile/presentation/views/widgets/medical_profile_view_body.dart';

class MedicalProfileView extends StatelessWidget {
  const MedicalProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      decoration: BackgroundDecoration.corners,
      body: const MedicalProfileViewBody(),
    );
  }
}
