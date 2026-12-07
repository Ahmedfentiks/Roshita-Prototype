import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_colors.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';

/// A drawing in place of the licence card. No picture is uploaded yet, and it
/// says so, to keep anyone from taking it for the real card. It stays light in
/// both themes, as a photo of a card would.
class LicenceCardPreview extends StatelessWidget {
  const LicenceCardPreview({super.key, required this.fileName});

  final String fileName;

  @override
  Widget build(BuildContext context) {
    Widget bar(double width, [Color color = AppColors.defaultIconDark]) =>
        FractionallySizedBox(
          widthFactor: width,
          child: Container(
            height: 8,
            margin: const EdgeInsets.only(bottom: 6),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        );

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.lightBlue,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ExcludeSemantics(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 56,
                  height: 66,
                  alignment: Alignment.bottomCenter,
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    color: AppColors.splashShape,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Align(
                    alignment: Alignment.bottomCenter,
                    heightFactor: 0.6,
                    child: CircleAvatar(
                      radius: 18,
                      backgroundColor: AppColors.defaultIconDark,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 4),
                      bar(0.8, AppColors.medicineCircleDarkTop),
                      bar(1),
                      bar(0.65),
                      bar(0.9),
                      bar(0.45),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '\u2066$fileName\u2069',
            style: Styles.captionSemiBold.copyWith(
              color: AppColors.medicineCircleDarkTop,
            ),
          ),
          Text(
            context.l10n.cardNotUploaded,
            style: Styles.caption.copyWith(color: AppColors.darkGray),
          ),
        ],
      ),
    );
  }
}
