import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/app_switch.dart';

class PreferenceRow extends StatelessWidget {
  const PreferenceRow({
    super.key,
    required this.title,
    required this.body,
    required this.value,
    required this.onChanged,
    this.leading,
  });

  final Widget? leading;
  final String title;
  final String body;
  final bool value;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return MergeSemantics(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: leading == null ? 0 : 16,
          vertical: leading == null ? 0 : 10,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (leading != null) ...[leading!, const SizedBox(width: 16)],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style:
                        (leading == null
                                ? Styles.subtitleMedium
                                : Styles.paragraphMedium)
                            .copyWith(color: colors.textPrimary),
                  ),
                  Text(
                    body,
                    style:
                        (leading == null
                                ? Styles.paragraphRegular
                                : Styles.smallParagraphRegular)
                            .copyWith(color: colors.textSecondary),
                  ),
                ],
              ),
            ),
            AppSwitch(value: value, onChanged: onChanged),
          ],
        ),
      ),
    );
  }
}
