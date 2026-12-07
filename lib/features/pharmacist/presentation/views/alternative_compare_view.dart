import 'package:flutter/material.dart';
import 'package:roshita/core/widgets/app_scaffold.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/alternative_compare_view_body.dart';

/// Two drugs side by side. It only lists what the database holds, and ranks
/// neither.
class AlternativeCompareView extends StatelessWidget {
  const AlternativeCompareView({super.key, required this.prescriptionId});

  final String prescriptionId;

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: AlternativeCompareViewBody(prescriptionId: prescriptionId),
    );
  }
}
