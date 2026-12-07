import 'package:flutter/material.dart';
import 'package:roshita/core/functions/show_app_dialog.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/widgets/app_dialog.dart';
import 'package:roshita/core/widgets/primary_button.dart';

/// Asks before a conversation is deleted for good. True when confirmed.
Future<bool> confirmDeleteConversation(BuildContext context) async {
  final l10n = context.l10n;
  final confirmed = await showAppDialog<bool>(
    context,
    dialog: AppDialog(
      icon: Icon(
        Icons.delete_outline,
        size: 40,
        color: context.colors.errorText,
      ),
      title: l10n.deleteConversationTitle,
      message: l10n.deleteConversationBody,
      actions: [
        Builder(
          builder: (dialogContext) => PrimaryButton(
            label: l10n.delete,
            isDestructive: true,
            onPressed: () => Navigator.of(dialogContext).pop(true),
          ),
        ),
      ],
    ),
  );
  return confirmed ?? false;
}
