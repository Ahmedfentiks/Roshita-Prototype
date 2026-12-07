import 'package:flutter/material.dart';
import 'package:roshita/core/widgets/app_scaffold.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/drug_alternatives_view_body.dart';

/// Looks up possible alternatives of any drug, outside a prescription. None
/// of them is a confirmed equivalent.
class DrugAlternativesView extends StatelessWidget {
  const DrugAlternativesView({super.key});

  @override
  Widget build(BuildContext context) {
    return const AppScaffold(body: DrugAlternativesViewBody());
  }
}
