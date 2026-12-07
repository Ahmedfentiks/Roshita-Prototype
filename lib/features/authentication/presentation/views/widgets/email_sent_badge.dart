import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_colors.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/widgets/app_icon.dart';
import 'package:roshita/core/widgets/icon_badge.dart';

/// An envelope in a ringed circle with a "sent" check mark.
class EmailSentBadge extends StatelessWidget {
  const EmailSentBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: context.colors.tint.withValues(alpha: 0.5),
          ),
          child: const IconBadge(
            icon: AppIconData(Icons.mark_email_read),
            size: 76,
            iconSize: 46,
          ),
        ),
        const PositionedDirectional(
          end: 4,
          bottom: 4,
          child: Icon(Icons.verified, color: AppColors.success, size: 24),
        ),
      ],
    );
  }
}
