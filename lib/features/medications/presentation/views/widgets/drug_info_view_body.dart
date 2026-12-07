import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/manager/load/load_cubit.dart';
import 'package:flutter/material.dart';
import 'package:roshita/core/widgets/loading_placeholder.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/widgets/load_state_view.dart';
import 'package:roshita/core/widgets/screen_header.dart';
import 'package:roshita/core/widgets/scrollable_content.dart';
import 'package:roshita/features/medications/domain/entities/drug.dart';
import 'package:roshita/features/medications/presentation/views/widgets/drug_info_content.dart';

/// The content of [DrugInfoView].
class DrugInfoViewBody extends StatelessWidget {
  const DrugInfoViewBody({super.key, required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return ScrollableContent(
      onRefresh: context.read<LoadCubit<DrugDetails>>().load,
      children: [
        ScreenHeader(title: context.l10n.drugInformationTitle, onBack: onBack),
        const SizedBox(height: 16),
        LoadStateView<DrugDetails>(
          shape: LoadingShape.detail,
          builder: (_, drug) => DrugInfoContent(drug: drug),
        ),
      ],
    );
  }
}
