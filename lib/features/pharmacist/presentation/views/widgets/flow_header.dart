import 'package:flutter/material.dart';
import 'package:roshita/core/utils/role_routes/pharmacist_routes.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/screen_header.dart';
import 'package:roshita/core/widgets/step_indicator.dart';

/// The steps of handling a prescription.
enum FlowStep { access, upload, review, report }

/// The compact title of the pharmacist's screens, with the flow progress when
/// the screen is part of it.
class FlowHeader extends StatelessWidget {
  const FlowHeader({
    super.key,
    required this.title,
    this.onBack,
    this.step,
    this.subtitle,
  });

  final String title;
  final String? subtitle;

  /// Defaults to going back, or to the dashboard.
  final VoidCallback? onBack;
  final FlowStep? step;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ScreenHeader(
          title: title,
          onBack: onBack ?? () => context.popOrGo(PharmacistRoutes.homePath),
        ),
        if (subtitle != null)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(
              subtitle!,
              textAlign: TextAlign.center,
              style: Styles.smallParagraphRegular.copyWith(
                color: context.colors.textMuted,
              ),
            ),
          ),
        if (step case final step?) ...[
          const SizedBox(height: 12),
          StepIndicator(
            current: step.index,
            labels: [
              l10n.stepAccess,
              l10n.stepUpload,
              l10n.stepReview,
              l10n.stepReport,
            ],
          ),
        ],
        const SizedBox(height: 16),
      ],
    );
  }
}
