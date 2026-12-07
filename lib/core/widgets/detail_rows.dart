import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/styles.dart';

/// Labels and values separated by dividers.
class DetailRows extends StatelessWidget {
  const DetailRows({super.key, required this.rows});

  /// Labels with their values, in display order.
  final Map<String, Widget> rows;

  /// The style of a plain text value.
  static Widget value(BuildContext context, String text, {Color? color}) =>
      Text(
        text,
        style: Styles.smallParagraphSemiBold.copyWith(
          color: color ?? context.colors.textPrimary,
        ),
      );

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Column(
      children: [
        for (final (index, row) in rows.entries.indexed) ...[
          if (index > 0) Divider(height: 1, color: colors.tintSoft),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 2,
                  child: Text(
                    row.key,
                    style: Styles.smallParagraphRegular.copyWith(
                      color: colors.textMuted,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 3,
                  child: Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: row.value,
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
