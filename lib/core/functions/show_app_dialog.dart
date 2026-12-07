import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:roshita/core/utils/context_extensions.dart';

/// Shows [dialog] above a blurred and dimmed copy of the current screen.
Future<T?> showAppDialog<T>(BuildContext context, {required Widget dialog}) {
  return showGeneralDialog<T>(
    context: context,
    barrierDismissible: true,
    barrierLabel: context.l10n.close,
    barrierColor: Colors.black.withValues(alpha: 0.3),
    pageBuilder: (_, _, _) => dialog,
    transitionBuilder: (_, animation, _, child) => BackdropFilter(
      filter: ImageFilter.blur(
        sigmaX: 3 * animation.value,
        sigmaY: 3 * animation.value,
      ),
      child: FadeTransition(opacity: animation, child: child),
    ),
  );
}
