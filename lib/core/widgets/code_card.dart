import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/app_card.dart';

/// A code someone reads out or scans, such as a prescription's access code,
/// shown large with a copy button.
class CodeCard extends StatelessWidget {
  const CodeCard({
    super.key,
    required this.title,
    required this.code,
    required this.note,
    required this.copiedMessage,
  });

  final String title;
  final String code;
  final String note;
  final String copiedMessage;

  /// Groups of four are easier to read out.
  static String grouped(String code) => [
    for (var i = 0; i < code.length; i += 4)
      code.substring(i, i + 4 > code.length ? code.length : i + 4),
  ].join(' ');

  Future<void> _copy(BuildContext context) async {
    await Clipboard.setData(ClipboardData(text: code));
    if (context.mounted) context.showMessage(copiedMessage);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return AppCard(
      child: Column(
        children: [
          Text(
            title,
            style: Styles.subtitleMedium.copyWith(color: colors.accent),
          ),
          const SizedBox(height: 12),
          SelectableText(
            grouped(code),
            textDirection: TextDirection.ltr,
            textAlign: TextAlign.center,
            style: Styles.titleSemiBold.copyWith(color: colors.textPrimary),
          ),
          const SizedBox(height: 12),
          Text(
            note,
            textAlign: TextAlign.center,
            style: Styles.smallParagraphRegular.copyWith(
              color: colors.textMuted,
            ),
          ),
          const SizedBox(height: 8),
          TextButton.icon(
            onPressed: () => _copy(context),
            icon: const Icon(Icons.copy, size: 18),
            label: Text(context.l10n.copyCode),
          ),
        ],
      ),
    );
  }
}
