import 'package:flutter/material.dart';
import 'package:roshita/core/widgets/app_scaffold.dart';
import 'package:roshita/features/medications/presentation/views/widgets/drug_info_view_body.dart';

/// What the drug database says about one drug.
class DrugInfoView extends StatelessWidget {
  const DrugInfoView({super.key, required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return AppScaffold(body: DrugInfoViewBody(onBack: onBack));
  }
}
