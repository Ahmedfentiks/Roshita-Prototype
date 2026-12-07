import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/styles.dart';

/// Selectable pill used for gender, yes/no and medical conditions.
class ChoicePill extends StatelessWidget {
  const ChoicePill({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: selected ? colors.tint : colors.surface,
        elevation: 1,
        shadowColor: colors.shadow,
        shape: StadiumBorder(
          side: BorderSide(color: selected ? colors.accent : colors.textMuted),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Container(
            constraints: const BoxConstraints(minWidth: 72, minHeight: 32),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 3),
            child: Center(
              widthFactor: 1,
              heightFactor: 1,
              child: Text(
                label,
                style: Styles.paragraphRegular.copyWith(color: colors.accent),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
