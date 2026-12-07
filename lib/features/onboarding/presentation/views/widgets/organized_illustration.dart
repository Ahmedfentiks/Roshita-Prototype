import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/features/onboarding/presentation/views/helpers/illustration_card_decoration.dart';
import 'package:roshita/features/onboarding/presentation/views/widgets/skeleton_line.dart';
import 'package:roshita/features/onboarding/presentation/views/widgets/illustration_schedule_card.dart';
import 'package:roshita/features/onboarding/presentation/views/widgets/illustration_record_card.dart';

/// Artwork of the first onboarding page: a record card over a schedule.
class OrganizedIllustration extends StatelessWidget {
  const OrganizedIllustration({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 300,
      height: 260,
      child: Stack(
        children: [
          const Positioned(
            left: 18,
            top: 82,
            child: IllustrationScheduleCard(),
          ),
          Positioned(
            left: 228,
            top: 22,
            child: Container(
              width: 50,
              height: 18,
              alignment: Alignment.center,
              decoration: illustrationCardDecoration(context, radius: 9),
              child: SkeletonLine(width: 26, color: context.colors.primary),
            ),
          ),
          const Positioned(left: 76, top: 8, child: IllustrationRecordCard()),
          Positioned(
            left: 214,
            top: 140,
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: illustrationCardDecoration(context, radius: 22),
              child: Icon(
                Icons.verified_user,
                color: context.colors.primary,
                size: 26,
              ),
            ),
          ),
          Positioned(
            left: 58,
            bottom: 14,
            child: SkeletonLine(
              width: 180,
              height: 22,
              color: context.colors.tintSoft,
            ),
          ),
        ],
      ),
    );
  }
}
