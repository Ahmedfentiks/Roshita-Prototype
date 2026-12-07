import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

enum QrCameraProblem { permissionDenied, unsupported, failed }

/// A live camera that reads QR codes. Tests use a stand-in.
abstract class QrCamera {
  /// Whether this platform can scan at all.
  bool get isSupported;

  /// Shows what the camera sees, and passes on the text of each QR code in it.
  Widget preview({
    required ValueChanged<String> onCode,
    required Widget Function(QrCameraProblem problem) errorBuilder,
  });
}

/// The device's camera, through `mobile_scanner`. It asks for permission when it
/// starts, pauses with the app, and stops when it leaves the screen.
class DeviceQrCamera implements QrCamera {
  const DeviceQrCamera();

  @override
  bool get isSupported =>
      kIsWeb ||
      defaultTargetPlatform == TargetPlatform.android ||
      defaultTargetPlatform == TargetPlatform.iOS;

  @override
  Widget preview({
    required ValueChanged<String> onCode,
    required Widget Function(QrCameraProblem problem) errorBuilder,
  }) => MobileScanner(
    onDetect: (capture) {
      for (final barcode in capture.barcodes) {
        final text = barcode.rawValue;
        if (barcode.format == BarcodeFormat.qrCode && text != null) {
          onCode(text);
        }
      }
    },
    errorBuilder: (_, error) => errorBuilder(switch (error.errorCode) {
      MobileScannerErrorCode.permissionDenied =>
        QrCameraProblem.permissionDenied,
      MobileScannerErrorCode.unsupported => QrCameraProblem.unsupported,
      _ => QrCameraProblem.failed,
    }),
    overlayBuilder: (_, _) => const _ScanFrame(),
  );
}

/// Marks where to hold the code. White shows over any camera picture.
class _ScanFrame extends StatelessWidget {
  const _ScanFrame();

  @override
  Widget build(BuildContext context) {
    return FractionallySizedBox(
      widthFactor: 0.7,
      heightFactor: 0.7,
      child: DecoratedBox(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.white, width: 3),
          borderRadius: BorderRadius.circular(16),
        ),
      ),
    );
  }
}
