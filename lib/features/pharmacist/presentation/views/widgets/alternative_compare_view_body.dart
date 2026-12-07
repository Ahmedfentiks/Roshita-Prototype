import 'package:flutter/material.dart';
import 'package:roshita/features/medications/domain/entities/drug.dart';
import 'package:roshita/core/widgets/loading_placeholder.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:roshita/core/utils/role_routes/pharmacist_routes.dart';
import 'package:roshita/core/manager/load/load_cubit.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/theme/status_colors.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/app_card.dart';
import 'package:roshita/core/widgets/footer_scroll_view.dart';
import 'package:roshita/core/widgets/secondary_button.dart';
import 'package:roshita/core/widgets/status_banner.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/flow_header.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/pharmacist_load_view.dart';

/// The content of [AlternativeCompareView].
class AlternativeCompareViewBody extends StatelessWidget {
  const AlternativeCompareViewBody({super.key, required this.prescriptionId});

  final String prescriptionId;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    return BlocBuilder<
      LoadCubit<(DrugDetails, DrugDetails)>,
      LoadState<(DrugDetails, DrugDetails)>
    >(
      builder: (context, state) {
        final loaded = state is LoadSuccess<(DrugDetails, DrugDetails)>
            ? state.data
            : null;
        return FooterScrollView(
          onRefresh: context.read<LoadCubit<(DrugDetails, DrugDetails)>>().load,
          footer: [
            SecondaryButton(
              label: l10n.returnToReport,
              leadingIcon: Icons.arrow_back,
              onPressed: () =>
                  context.go(PharmacistRoutes.safetyPath(prescriptionId)),
            ),
          ],
          children: [
            FlowHeader(
              title: l10n.alternativesComparison,
              onBack: () => context.popOrGo(
                PharmacistRoutes.alternativeSearchPath(prescriptionId),
              ),
            ),
            StatusBanner(
              tone: StatusTone.critical,
              title: l10n.safetyNotice,
              message: l10n.comparisonOnly,
            ),
            const SizedBox(height: 12),
            PharmacistLoadView<(DrugDetails, DrugDetails)>(
              shape: LoadingShape.detail,
              builder: (context, drugs) {
                final (first, second) = drugs;
                Widget cell(String text, {bool isHeading = false}) => Padding(
                  padding: const EdgeInsets.all(8),
                  child: Text(
                    text,
                    maxLines: 6,
                    overflow: TextOverflow.ellipsis,
                    style: (isHeading ? Styles.captionSemiBold : Styles.caption)
                        .copyWith(color: colors.textPrimary),
                  ),
                );
                String known(String? text) =>
                    text == null || text.trim().isEmpty
                    ? l10n.notProvided
                    : text;
                TableRow row(
                  String label,
                  String Function(DrugDetails drug) read,
                ) => TableRow(
                  children: [
                    cell(label, isHeading: true),
                    cell(read(first)),
                    cell(read(second)),
                  ],
                );
                return AppCard(
                  padding: const EdgeInsets.all(4),
                  child: Table(
                    border: TableBorder(
                      horizontalInside: BorderSide(color: colors.border),
                    ),
                    children: [
                      TableRow(
                        children: [
                          cell(l10n.attribute, isHeading: true),
                          cell(first.name, isHeading: true),
                          cell(second.name, isHeading: true),
                        ],
                      ),
                      row(
                        l10n.drugCategories,
                        (drug) => known(drug.categories.take(3).join(', ')),
                      ),
                      row(l10n.indication, (drug) => known(drug.indication)),
                      row(
                        l10n.mechanism,
                        (drug) => known(drug.mechanismOfAction),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        );
      },
    );
  }
}
