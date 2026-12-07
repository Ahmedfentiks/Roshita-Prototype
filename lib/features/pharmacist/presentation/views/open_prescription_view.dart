import 'package:flutter/material.dart';
import 'package:roshita/core/widgets/app_background.dart';
import 'package:roshita/core/widgets/app_scaffold.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/open_prescription_view_body.dart';

/// Opens a patient's prescription with its access code, typed or scanned.
class OpenPrescriptionView extends StatelessWidget {
  const OpenPrescriptionView({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      decoration: BackgroundDecoration.topShape,
      body: const OpenPrescriptionViewBody(),
    );
  }
}
