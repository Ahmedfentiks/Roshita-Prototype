import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/features/onboarding/presentation/views/helpers/illustration_card_decoration.dart';
import 'package:roshita/features/onboarding/presentation/views/widgets/skeleton_line.dart';

class IllustrationRecordCard extends StatelessWidget {
  const IllustrationRecordCard({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      width: 158,
      height: 190,
      padding: const EdgeInsets.all(16),
      decoration: illustrationCardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SkeletonLine(width: 48, height: 12),
          const SizedBox(height: 16),
          Row(
            children: [
              CircleAvatar(
                radius: 17,
                backgroundColor: colors.primary,
                child: Text(
                  'R',
                  style: Styles.paragraphMedium.copyWith(
                    color: colors.onPrimary,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SkeletonLine(width: 72),
                  SizedBox(height: 7),
                  SkeletonLine(width: 58),
                ],
              ),
            ],
          ),
          const SizedBox(height: 18),
          for (final width in const [84.0, 64.0, 78.0])
            Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Row(
                children: [
                  Icon(Icons.check, size: 10, color: colors.accent),
                  const SizedBox(width: 8),
                  SkeletonLine(width: width),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
