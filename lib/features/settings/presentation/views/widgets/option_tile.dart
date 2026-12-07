import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';

/// A selectable tinted tile, outlined while selected.
class OptionTile extends StatelessWidget {
  const OptionTile({
    super.key,
    required this.selected,
    required this.onTap,
    required this.height,
    required this.child,
  });

  final bool selected;
  final VoidCallback onTap;
  final double height;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: colors.tintSoft,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(
            color: selected ? colors.accent : Colors.transparent,
            width: 1.2,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          // Grows past the design height when large text needs it.
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: height),
            child: Center(heightFactor: 1, child: child),
          ),
        ),
      ),
    );
  }
}
