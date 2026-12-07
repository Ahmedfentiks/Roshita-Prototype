import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_colors.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/theme/status_colors.dart';
import 'package:roshita/core/utils/styles.dart';

/// Artwork with an explanation, for a list that is waiting for input or has
/// nothing to show.
class IllustratedMessage extends StatelessWidget {
  const IllustratedMessage({
    super.key,
    required this.icon,
    required this.message,
    this.title,
    this.notFound = false,
  });

  final IconData icon;
  final String? title;
  final String message;

  /// Marks the artwork with a red cross.
  final bool notFound;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
      child: Column(
        children: [
          ExcludeSemantics(
            child: SizedBox.square(
              dimension: 128,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  DecoratedBox(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: colors.tintSoft,
                    ),
                    child: Icon(icon, size: 64, color: colors.accent),
                  ),
                  if (notFound)
                    Align(
                      alignment: AlignmentDirectional.topEnd,
                      child: CircleAvatar(
                        radius: 18,
                        backgroundColor: context
                            .statusColors(StatusTone.critical)
                            .solid,
                        child: const Icon(
                          Icons.close,
                          size: 22,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          if (title != null) ...[
            Text(
              title!,
              textAlign: TextAlign.center,
              style: Styles.titleSemiBold.copyWith(color: colors.accent),
            ),
            const SizedBox(height: 8),
          ],
          Text(
            message,
            textAlign: TextAlign.center,
            style: Styles.smallParagraphRegular.copyWith(
              color: colors.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}
