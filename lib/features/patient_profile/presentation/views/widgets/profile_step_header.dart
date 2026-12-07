import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/info_pill.dart';

class ProfileStepHeader extends StatelessWidget {
  const ProfileStepHeader({
    super.key,
    required this.icon,
    required this.title,
    required this.body,
    this.stepLabel,
  });

  final Widget icon;

  /// Null when one section is being edited, which has no steps.
  final String? stepLabel;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Column(
      children: [
        Container(
          width: 96,
          height: 96,
          alignment: Alignment.center,
          decoration: BoxDecoration(color: colors.tint, shape: BoxShape.circle),
          child: ExcludeSemantics(child: icon),
        ),
        if (stepLabel != null) ...[
          const SizedBox(height: 4),
          InfoPill(label: stepLabel!),
        ],
        const SizedBox(height: 16),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 48),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: Styles.mainTitleSemiBold.copyWith(color: colors.textPrimary),
          ),
        ),
        const SizedBox(height: 8),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 64),
          child: Text(
            body,
            textAlign: TextAlign.center,
            style: Styles.paragraphRegular.copyWith(
              color: colors.textSecondary,
            ),
          ),
        ),
      ],
    );
  }
}
