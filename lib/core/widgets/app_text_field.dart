import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/styles.dart';

enum AppTextFieldVariant {
  /// White field with a soft shadow.
  elevated,

  /// Transparent field with a thin border.
  outlined,

  /// Rounded bordered field used for searching and adding entries.
  pill,
}

/// Text field with an optional label above it.
class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    this.label,
    this.hint,
    this.controller,
    this.focusNode,
    this.prefixIcon,
    this.suffix,
    this.obscureText = false,
    this.readOnly = false,
    this.maxLines = 1,
    this.maxLength,
    this.keyboardType,
    this.textInputAction,
    this.autofillHints,
    this.onChanged,
    this.onSubmitted,
    this.variant = AppTextFieldVariant.elevated,
  });

  final String? label;
  final String? hint;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final IconData? prefixIcon;
  final Widget? suffix;
  final bool obscureText;
  final bool readOnly;
  final int maxLines;

  /// Limits the input and shows a counter under the field.
  final int? maxLength;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final Iterable<String>? autofillHints;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final AppTextFieldVariant variant;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final elevated = variant == AppTextFieldVariant.elevated;
    final isPill = variant == AppTextFieldVariant.pill;
    final radius = BorderRadius.circular(isPill ? 24 : 16);
    final borderColor = switch (variant) {
      AppTextFieldVariant.elevated => Colors.transparent,
      AppTextFieldVariant.outlined => colors.textMuted,
      AppTextFieldVariant.pill => colors.textSecondary,
    };
    OutlineInputBorder border(Color color) => OutlineInputBorder(
      borderRadius: radius,
      borderSide: BorderSide(color: color),
    );

    final field = TextField(
      controller: controller,
      focusNode: focusNode,
      obscureText: obscureText,
      readOnly: readOnly,
      maxLines: maxLines,
      maxLength: maxLength,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      autofillHints: autofillHints,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      style: Styles.paragraphRegular.copyWith(color: colors.textSecondary),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: Styles.paragraphRegular.copyWith(color: colors.textMuted),
        filled: !isPill ? elevated : true,
        fillColor: colors.surface,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
        prefixIconConstraints: const BoxConstraints(minWidth: 48),
        suffixIconConstraints: const BoxConstraints(minWidth: 48),
        prefixIcon: prefixIcon == null
            ? null
            : Icon(prefixIcon, size: 24, color: colors.textSecondary),
        suffixIcon: suffix,
        constraints: const BoxConstraints(minHeight: 48),
        enabledBorder: border(borderColor),
        focusedBorder: border(colors.accent),
      ),
    );

    final body = elevated
        ? DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: radius,
              boxShadow: [
                BoxShadow(
                  color: colors.shadow,
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: field,
          )
        : field;

    if (label == null) return Semantics(label: hint, child: body);

    final labelStyle = elevated
        ? Styles.paragraphMedium
        : Styles.paragraphRegular;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label!, style: labelStyle.copyWith(color: colors.textPrimary)),
        const SizedBox(height: 8),
        Semantics(label: label, child: body),
      ],
    );
  }
}
