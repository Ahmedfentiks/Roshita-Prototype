import 'package:flutter/material.dart';
import 'package:roshita/core/functions/show_app_dialog.dart';
import 'package:roshita/core/widgets/app_dialog.dart';
import 'package:roshita/core/widgets/app_icon.dart';
import 'package:roshita/core/widgets/icon_badge.dart';

Future<void> showSuccessDialog(
  BuildContext context, {
  required String title,
  required String message,
}) {
  return showAppDialog<void>(
    context,
    dialog: AppDialog(
      icon: const IconBadge(icon: AppIconData(Icons.check), size: 56),
      title: title,
      message: message,
    ),
  );
}
