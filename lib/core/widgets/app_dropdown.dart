import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/theme/status_colors.dart';
import 'package:roshita/core/utils/styles.dart';

/// A labelled drop down in the outlined style of the design.
class AppDropdown<T> extends StatelessWidget {
  const AppDropdown({
    super.key,
    required this.label,
    required this.options,
    required this.value,
    required this.hint,
    required this.onChanged,
    this.highlighted = false,
    this.prefixIcon,
    this.elevated = false,
    this.borderColor,
  });

  final String label;

  /// Values with their labels, in display order.
  final Map<T, String> options;
  final T? value;
  final String hint;
  final ValueChanged<T?> onChanged;

  /// Marks a required value that is still missing.
  final bool highlighted;
  final IconData? prefixIcon;

  /// Matches the white fields of the sign up forms.
  final bool elevated;

  /// The border at rest, where it should match an outlined text field
  /// (`textMuted`) instead of the default.
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final warning = context.statusColors(StatusTone.moderate);
    final style = Styles.smallParagraphRegular.copyWith(
      color: colors.textPrimary,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          highlighted ? '$label *' : label,
          style: (elevated ? Styles.paragraphMedium : Styles.caption).copyWith(
            color: highlighted
                ? warning.foreground
                : elevated
                ? colors.textPrimary
                : colors.textMuted,
          ),
        ),
        SizedBox(height: elevated ? 8 : 4),
        Semantics(
          label: label,
          child: Container(
            constraints: const BoxConstraints(minHeight: 48),
            padding: const EdgeInsetsDirectional.only(start: 12, end: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(elevated ? 16 : 12),
              color: elevated ? colors.surface : null,
              border: elevated && !highlighted
                  ? null
                  : Border.all(
                      color: highlighted
                          ? warning.solid
                          : borderColor ?? colors.border,
                    ),
              boxShadow: [
                if (elevated)
                  BoxShadow(
                    color: colors.shadow,
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
              ],
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<T>(
                value: value,
                isExpanded: true,
                itemHeight: null,
                borderRadius: BorderRadius.circular(12),
                dropdownColor: colors.popup,
                hint: Text(
                  hint,
                  overflow: TextOverflow.ellipsis,
                  style: style.copyWith(color: colors.textMuted),
                ),
                style: style,
                selectedItemBuilder: (_) => [
                  for (final text in options.values)
                    Row(
                      children: [
                        if (prefixIcon != null) ...[
                          Icon(prefixIcon, color: colors.textSecondary),
                          const SizedBox(width: 12),
                        ],
                        Expanded(
                          child: Text(
                            text,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: style,
                          ),
                        ),
                      ],
                    ),
                ],
                items: [
                  for (final MapEntry(:key, value: text) in options.entries)
                    DropdownMenuItem(value: key, child: Text(text)),
                ],
                onChanged: onChanged,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
