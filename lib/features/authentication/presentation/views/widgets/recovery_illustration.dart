import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_colors.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';

/// A tilted prescription slip with a recovery badge.
class RecoveryIllustration extends StatelessWidget {
  const RecoveryIllustration({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    Widget line(double width, [double height = 5]) => Container(
      width: width,
      height: height,
      margin: const EdgeInsets.only(bottom: 7),
      decoration: BoxDecoration(
        color: colors.tintSoft,
        borderRadius: BorderRadius.circular(height / 2),
      ),
    );

    // The artwork keeps its shape; large text must not distort it.
    return ExcludeSemantics(
      child: MediaQuery.withNoTextScaling(
        child: SizedBox(
          width: 132,
          height: 104,
          child: Stack(
            children: [
              Positioned(
                left: 14,
                top: 4,
                child: Transform.rotate(
                  angle: -0.08,
                  child: Container(
                    width: 90,
                    height: 90,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: colors.surface,
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(color: colors.shadow, blurRadius: 12),
                      ],
                    ),
                    child: FittedBox(
                      alignment: Alignment.topLeft,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                'Rx',
                                style: Styles.smallParagraphSemiBold.copyWith(
                                  color: colors.accent,
                                ),
                              ),
                              const SizedBox(width: 10),
                              line(36, 8),
                            ],
                          ),
                          const SizedBox(height: 4),
                          line(60),
                          line(46),
                          Row(
                            children: [
                              const CircleAvatar(
                                radius: 3.5,
                                backgroundColor: AppColors.success,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                context.l10n.illustrationVerified.toUpperCase(),
                                style: Styles.microSemiBold.copyWith(
                                  color: colors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                right: 8,
                bottom: 2,
                child: CircleAvatar(
                  radius: 24,
                  backgroundColor: colors.primary,
                  child: Icon(
                    Icons.lock_reset,
                    color: colors.onPrimary,
                    size: 26,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
