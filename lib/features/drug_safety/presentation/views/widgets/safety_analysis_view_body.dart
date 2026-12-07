import 'package:flutter/material.dart';
import 'package:roshita/core/widgets/loading_placeholder.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/manager/load/load_cubit.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/widgets/load_state_view.dart';
import 'package:roshita/core/widgets/screen_header.dart';
import 'package:roshita/core/widgets/scrollable_content.dart';
import 'package:roshita/features/drug_safety/domain/entities/safety_analysis.dart';
import 'package:roshita/features/drug_safety/presentation/views/widgets/safety_analysis_content.dart';

/// The content of [SafetyAnalysisView].
class SafetyAnalysisViewBody extends StatelessWidget {
  const SafetyAnalysisViewBody({super.key, required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return ScrollableContent(
      onRefresh: context.read<LoadCubit<SafetyAnalysis>>().load,
      children: [
        ScreenHeader(title: context.l10n.checkSafety, onBack: onBack),
        const SizedBox(height: 24),
        LoadStateView<SafetyAnalysis>(
          shape: LoadingShape.detail,
          builder: (context, analysis) =>
              SafetyAnalysisContent(analysis: analysis),
        ),
      ],
    );
  }
}
