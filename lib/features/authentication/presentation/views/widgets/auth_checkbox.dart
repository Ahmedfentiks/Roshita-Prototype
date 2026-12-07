import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';

class AuthCheckbox extends StatelessWidget {
  const AuthCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
    required this.semanticLabel,
  });

  final bool value;
  final ValueChanged<bool> onChanged;
  final String semanticLabel;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: 28,
      child: Transform.scale(
        scale: 0.92,
        child: Checkbox(
          value: value,
          semanticLabel: semanticLabel,
          onChanged: (checked) => onChanged(checked ?? false),
          activeColor: context.colors.primary,
          checkColor: context.colors.onPrimary,
          side: BorderSide(color: context.colors.textMuted, width: 1.5),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(2)),
          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
      ),
    );
  }
}
