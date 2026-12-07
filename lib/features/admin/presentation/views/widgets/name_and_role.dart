import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/theme/status_colors.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/status_chip.dart';

class NameAndRole extends StatelessWidget {
  const NameAndRole({super.key, required this.name, required this.role});

  final String name;
  final String role;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 4,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(
          name,
          style: Styles.paragraphMedium.copyWith(
            color: context.colors.textPrimary,
          ),
        ),
        StatusChip(label: role, tone: StatusTone.minor),
      ],
    );
  }
}
