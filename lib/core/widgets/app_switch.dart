import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';

/// The compact switch of the design.
class AppSwitch extends StatelessWidget {
  const AppSwitch({super.key, required this.value, required this.onChanged});

  final bool value;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    return Transform.scale(
      scale: 0.62,
      alignment: AlignmentDirectional.topEnd,
      child: Switch(
        value: value,
        onChanged: onChanged,
        thumbColor: WidgetStatePropertyAll(context.colors.onPrimary),
        trackColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? context.colors.primary
              : context.colors.disabled,
        ),
        trackOutlineColor: const WidgetStatePropertyAll(Colors.transparent),
        thumbIcon: const WidgetStatePropertyAll(
          Icon(Icons.circle, color: Colors.transparent),
        ),
      ),
    );
  }
}
