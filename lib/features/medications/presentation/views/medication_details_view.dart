import 'package:flutter/material.dart';
import 'package:roshita/features/medications/presentation/views/widgets/medication_details_view_body.dart';
import 'package:roshita/core/widgets/app_scaffold.dart';
import 'package:roshita/core/widgets/navy_theme.dart';

class MedicationDetailsView extends StatelessWidget {
  const MedicationDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return const NavyTheme(
      child: AppScaffold(body: MedicationDetailsViewBody()),
    );
  }
}
