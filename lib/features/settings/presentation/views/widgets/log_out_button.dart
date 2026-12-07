import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/features/settings/presentation/views/helpers/show_logout_dialog.dart';

/// Asks for confirmation, then signs out.
class LogOutButton extends StatelessWidget {
  const LogOutButton({super.key});

  @override
  Widget build(BuildContext context) {
    return FilledButton.icon(
      onPressed: () => showLogoutDialog(context),
      iconAlignment: IconAlignment.end,
      icon: const Icon(Icons.logout, size: 18),
      label: Text(context.l10n.logOut, style: Styles.button),
      style: FilledButton.styleFrom(
        minimumSize: const Size.fromHeight(48),
        backgroundColor: context.colors.errorField,
        foregroundColor: context.colors.errorText,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }
}
