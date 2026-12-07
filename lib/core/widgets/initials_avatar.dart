import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/functions/initials_of.dart';

/// A round badge with someone's initials.
class InitialsAvatar extends StatelessWidget {
  const InitialsAvatar({super.key, required this.name, this.size = 44});

  final String name;
  final double size;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return ExcludeSemantics(
      child: CircleAvatar(
        radius: size / 2,
        backgroundColor: colors.tint,
        child: Padding(
          padding: const EdgeInsets.all(6),
          // Large text settings must not push the letters out of the circle.
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              initialsOf(name),
              style: Styles.paragraphMedium.copyWith(color: colors.textPrimary),
            ),
          ),
        ),
      ),
    );
  }
}
