import 'package:flutter/material.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/role_routes/pharmacist_routes.dart';
import 'package:roshita/core/widgets/screen_header.dart';
import 'package:roshita/core/widgets/scrollable_content.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/drug_alternatives_result.dart';

/// The content of [DrugAlternativeResultsView].
class DrugAlternativeResultsViewBody extends StatelessWidget {
  const DrugAlternativeResultsViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ScrollableContent(
      children: [
        ScreenHeader(
          title: l10n.drugAlternativesTitle,
          // Back to the search for another drug.
          onBack: () => context.popOrGo(PharmacistRoutes.drugAlternativesPath),
        ),
        const SizedBox(height: 16),
        const DrugAlternativesResult(),
      ],
    );
  }
}
