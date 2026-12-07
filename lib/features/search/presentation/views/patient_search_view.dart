import 'package:flutter/material.dart';
import 'package:roshita/core/widgets/app_scaffold.dart';
import 'package:roshita/features/search/presentation/views/widgets/patient_search_view_body.dart';

/// The patient's search: their prescriptions and medications, and the drug
/// database.
class PatientSearchView extends StatelessWidget {
  const PatientSearchView({super.key});

  @override
  Widget build(BuildContext context) {
    return const AppScaffold(body: PatientSearchViewBody());
  }
}
