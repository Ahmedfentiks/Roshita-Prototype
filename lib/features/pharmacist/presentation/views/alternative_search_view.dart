import 'dart:async';

import 'package:flutter/material.dart';
import 'package:roshita/core/widgets/app_scaffold.dart';
import 'package:roshita/features/medications/domain/entities/drug.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/alternative_search_view_body.dart';

/// Searches the drug database and picks two to compare.
class AlternativeSearchView extends StatelessWidget {
  const AlternativeSearchView({
    super.key,
    required this.prescriptionId,
    required this.search,
    required this.minQueryLength,
  });

  final String prescriptionId;

  /// Throws nothing: a failed search returns null.
  final Future<List<DrugSummary>?> Function(String query) search;

  final int minQueryLength;

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: AlternativeSearchViewBody(
        prescriptionId: prescriptionId,
        search: search,
        minQueryLength: minQueryLength,
      ),
    );
  }
}
