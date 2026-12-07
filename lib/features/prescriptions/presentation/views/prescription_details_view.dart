import 'package:flutter/material.dart';
import 'package:roshita/features/prescriptions/presentation/views/widgets/prescription_details_view_body.dart';
import 'package:roshita/core/widgets/app_scaffold.dart';
import 'package:roshita/core/widgets/navy_theme.dart';

class PrescriptionDetailsView extends StatelessWidget {
  const PrescriptionDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return const NavyTheme(
      child: AppScaffold(body: PrescriptionDetailsViewBody()),
    );
  }
}
