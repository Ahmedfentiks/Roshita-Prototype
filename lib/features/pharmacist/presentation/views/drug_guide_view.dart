import 'package:flutter/material.dart';
import 'package:roshita/core/widgets/app_scaffold.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/drug_guide_view_body.dart';

/// Looks a drug up to read its listed strengths and forms. It gives no dose.
class DrugGuideView extends StatelessWidget {
  const DrugGuideView({super.key});

  @override
  Widget build(BuildContext context) {
    return const AppScaffold(body: DrugGuideViewBody());
  }
}
