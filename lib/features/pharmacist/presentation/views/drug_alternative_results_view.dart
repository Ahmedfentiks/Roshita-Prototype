import 'package:flutter/material.dart';
import 'package:roshita/core/widgets/app_scaffold.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/drug_alternative_results_view_body.dart';

/// The alternatives of one drug, on a page of their own.
class DrugAlternativeResultsView extends StatelessWidget {
  const DrugAlternativeResultsView({super.key});

  @override
  Widget build(BuildContext context) {
    return const AppScaffold(body: DrugAlternativeResultsViewBody());
  }
}
