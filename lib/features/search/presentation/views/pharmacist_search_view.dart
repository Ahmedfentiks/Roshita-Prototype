import 'package:flutter/material.dart';
import 'package:roshita/core/widgets/app_scaffold.dart';
import 'package:roshita/features/search/presentation/views/widgets/pharmacist_search_view_body.dart';

/// The pharmacist's search: approved patients, their own prescriptions and
/// reports, and the drug database.
class PharmacistSearchView extends StatelessWidget {
  const PharmacistSearchView({super.key});

  @override
  Widget build(BuildContext context) {
    return const AppScaffold(body: PharmacistSearchViewBody());
  }
}
