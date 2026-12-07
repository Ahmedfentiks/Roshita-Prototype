import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:roshita/core/utils/theme/app_colors.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/functions/show_app_dialog.dart';
import 'package:roshita/core/widgets/app_dialog.dart';
import 'package:roshita/core/widgets/primary_button.dart';

/// A destructive action confirmation. Dismissing it counts as cancelling. It
/// shows the drawing at [iconAsset], or else [icon].
Future<bool> showConfirmDialog(
  BuildContext context, {
  String? iconAsset,
  IconData? icon,
  required String title,
  required String message,
  required String confirmLabel,
}) async {
  final confirmed = await showAppDialog<bool>(
    context,
    dialog: Builder(
      builder: (dialogContext) => AppDialog(
        // The drawn icons sit on a light circle in both themes.
        icon: CircleAvatar(
          radius: 32,
          backgroundColor: AppColors.main2,
          child: iconAsset == null
              ? Icon(icon, size: 36, color: AppColors.main)
              : SvgPicture.asset(
                  iconAsset,
                  width: 40,
                  height: 40,
                  excludeFromSemantics: true,
                ),
        ),
        title: title,
        message: message,
        actions: [
          PrimaryButton(
            label: dialogContext.l10n.cancel,
            minHeight: 40,
            onPressed: () => Navigator.of(dialogContext).pop(false),
          ),
          PrimaryButton(
            label: confirmLabel,
            minHeight: 40,
            isDestructive: true,
            onPressed: () => Navigator.of(dialogContext).pop(true),
          ),
        ],
      ),
    ),
  );
  return confirmed ?? false;
}
