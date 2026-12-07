import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/theme/status_colors.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';

/// A titled set of outlined pills, such as a patient's allergies.
class ProfileChipGroup extends StatelessWidget {
  const ProfileChipGroup({
    super.key,
    required this.title,
    required this.entries,
    this.tone,
  });

  final String title;
  final List<String> entries;

  /// Colors the pills, to draw the eye to what matters for safety.
  final StatusTone? tone;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tint = tone == null ? null : context.statusColors(tone!);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Styles.paragraphMedium.copyWith(color: colors.accent),
        ),
        const SizedBox(height: 8),
        if (entries.isEmpty)
          Text(
            context.l10n.noneInProfile,
            style: Styles.caption.copyWith(color: colors.textMuted),
          )
        else
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final entry in entries)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: tint?.background,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: tint?.solid ?? colors.accent),
                  ),
                  child: Text(
                    entry,
                    style: Styles.caption.copyWith(
                      color: tint?.foreground ?? colors.textPrimary,
                    ),
                  ),
                ),
            ],
          ),
      ],
    );
  }
}
