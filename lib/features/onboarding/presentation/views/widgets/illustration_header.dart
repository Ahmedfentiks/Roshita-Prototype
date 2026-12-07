import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/app_icon.dart';
import 'package:roshita/core/widgets/icon_badge.dart';
import 'package:roshita/features/onboarding/presentation/views/widgets/skeleton_line.dart';

class IllustrationHeader extends StatelessWidget {
  const IllustrationHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Row(
      children: [
        const IconBadge(icon: AppIconData(Icons.medication_outlined), size: 32),
        const SizedBox(width: 12),
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SkeletonLine(width: 104, height: 9),
            SizedBox(height: 6),
            SkeletonLine(width: 64),
          ],
        ),
        const Spacer(),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
          decoration: BoxDecoration(
            color: colors.tint,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            context.l10n.illustrationVerified,
            style: Styles.micro.copyWith(color: colors.accent),
          ),
        ),
      ],
    );
  }
}
