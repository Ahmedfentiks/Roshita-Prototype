import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';

/// A small button beside an ID that copies [value] and says so.
class CopyIconButton extends StatelessWidget {
  const CopyIconButton({super.key, required this.value});

  final String value;

  Future<void> _copy(BuildContext context) async {
    final message = context.l10n.idCopied;
    await Clipboard.setData(ClipboardData(text: value));
    if (context.mounted) context.showMessage(message);
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: context.l10n.copyId,
      onPressed: () => _copy(context),
      icon: Icon(Icons.copy_outlined, size: 16, color: context.colors.accent),
      padding: EdgeInsets.zero,
      visualDensity: VisualDensity.compact,
      constraints: const BoxConstraints.tightFor(width: 32, height: 28),
    );
  }
}
