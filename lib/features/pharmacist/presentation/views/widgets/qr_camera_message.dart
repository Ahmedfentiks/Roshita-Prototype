import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/qr_camera.dart';

/// Takes the camera's place when there is nothing to show.
class QrCameraMessage extends StatelessWidget {
  const QrCameraMessage({super.key, required this.problem, this.onRetry});

  final QrCameraProblem problem;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    // Trying again cannot add support to a device.
    final canRetry = onRetry != null && problem != QrCameraProblem.unsupported;

    return ColoredBox(
      color: colors.tintSoft,
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.no_photography_outlined,
                size: 40,
                color: colors.textMuted,
              ),
              const SizedBox(height: 12),
              Text(
                switch (problem) {
                  QrCameraProblem.permissionDenied => l10n.errorCameraDenied,
                  QrCameraProblem.unsupported => l10n.qrUnsupported,
                  QrCameraProblem.failed => l10n.qrCameraFailed,
                },
                textAlign: TextAlign.center,
                style: Styles.smallParagraphRegular.copyWith(
                  color: colors.textPrimary,
                ),
              ),
              if (canRetry)
                TextButton(
                  onPressed: onRetry,
                  child: Text(l10n.retry, style: Styles.button),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
