import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_colors.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/theme/status_colors.dart';
import 'package:roshita/core/utils/styles.dart';

/// The artwork, title and explanation of a screen that reports an outcome.
class ResultHero extends StatelessWidget {
  const ResultHero({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.badgeIcon,
    this.succeeded = false,
  });

  final IconData icon;
  final String title;
  final String message;

  /// A small red mark over the corner of the artwork.
  final IconData? badgeIcon;

  /// Draws the green circle of a completed action.
  final bool succeeded;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final safe = context.statusColors(StatusTone.safe);
    return Column(
      children: [
        const SizedBox(height: 24),
        SizedBox.square(
          dimension: 140,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: succeeded ? safe.background : colors.tintSoft,
                ),
                child: succeeded
                    ? CircleAvatar(
                        radius: 48,
                        backgroundColor: safe.solid,
                        child: Icon(icon, size: 56, color: AppColors.white),
                      )
                    : Icon(icon, size: 64, color: colors.accent),
              ),
              if (badgeIcon != null)
                Align(
                  alignment: AlignmentDirectional.bottomEnd,
                  child: CircleAvatar(
                    radius: 20,
                    backgroundColor: context
                        .statusColors(StatusTone.critical)
                        .solid,
                    child: Icon(badgeIcon, size: 22, color: AppColors.white),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        Text(
          title,
          textAlign: TextAlign.center,
          style: Styles.mainTitleSemiBold.copyWith(color: colors.textPrimary),
        ),
        const SizedBox(height: 8),
        Text(
          message,
          textAlign: TextAlign.center,
          style: Styles.smallParagraphRegular.copyWith(color: colors.textMuted),
        ),
        const SizedBox(height: 24),
      ],
    );
  }
}
