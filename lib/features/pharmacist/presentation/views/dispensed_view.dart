import 'package:flutter/material.dart';
import 'package:roshita/core/widgets/app_scaffold.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/dispensed_view_body.dart';

/// Shown after medications are handed out.
class DispensedView extends StatelessWidget {
  const DispensedView({super.key, required this.prescriptionId});

  final String prescriptionId;

  @override
  Widget build(BuildContext context) {
    return AppScaffold(body: DispensedViewBody(prescriptionId: prescriptionId));
  }
}
