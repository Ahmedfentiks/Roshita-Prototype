import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/manager/load/load_cubit.dart';
import 'package:roshita/core/widgets/search_button.dart';
import 'package:roshita/features/search/domain/entities/search_scope.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/widgets/activity_tabs.dart';
import 'package:roshita/core/widgets/load_state_view.dart';
import 'package:roshita/core/widgets/navy_theme.dart';
import 'package:roshita/core/widgets/screen_header.dart';
import 'package:roshita/core/widgets/scrollable_content.dart';
import 'package:roshita/features/medications/domain/entities/medication.dart';
import 'package:roshita/features/medications/presentation/views/widgets/medication_card.dart';

/// The content of [MedicationsView].
class MedicationsViewBody extends StatelessWidget {
  const MedicationsViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return NavyTheme(
      child: ScrollableContent(
        onRefresh: context.read<LoadCubit<List<Medication>>>().load,
        children: [
          Builder(
            builder: (context) => ScreenHeader(
              title: context.l10n.medicationsTitle,
              trailing: SearchButton(
                onPressed: () => context.push(
                  AppRouter.searchPath,
                  extra: SearchScope.medications,
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          LoadStateView<List<Medication>>(
            builder: (context, medications) => ActivityTabs<Medication>(
              items: medications,
              isActive: (medication) => medication.isActive,
              emptyText: context.l10n.noMedicationsHere,
              itemBuilder: (context, medication) => MedicationCard(
                key: ValueKey(medication.id),
                medication: medication,
                onViewDetails: () =>
                    context.push(AppRouter.medicationPath(medication.id)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
