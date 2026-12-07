import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/copy_icon_button.dart';
import 'package:roshita/core/widgets/initials_avatar.dart';

/// A patient's name and a few lines about them.
class PatientIdentity extends StatelessWidget {
  const PatientIdentity({
    super.key,
    required this.name,
    this.lines = const [],
    this.size = 56,
    this.copyValue,
  });

  final String name;
  final List<String> lines;
  final double size;

  /// The patient's ID, to copy from a button beside the last line.
  final String? copyValue;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Row(
      children: [
        InitialsAvatar(name: name, size: size),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: Styles.subtitleSemiBold.copyWith(
                  color: colors.textPrimary,
                ),
              ),
              for (final (index, line) in lines.indexed)
                if (copyValue != null && index == lines.length - 1)
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          line,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Styles.caption.copyWith(
                            color: colors.textMuted,
                          ),
                        ),
                      ),
                      CopyIconButton(value: copyValue!),
                    ],
                  )
                else
                  Text(
                    line,
                    style: Styles.caption.copyWith(color: colors.textMuted),
                  ),
            ],
          ),
        ),
      ],
    );
  }
}
