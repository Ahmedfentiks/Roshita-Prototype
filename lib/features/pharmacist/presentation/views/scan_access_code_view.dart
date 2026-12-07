import 'package:flutter/material.dart';
import 'package:roshita/core/widgets/app_background.dart';
import 'package:roshita/core/widgets/app_scaffold.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/qr_camera.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/scan_access_code_view_body.dart';

/// Scans the QR code of a prescription's access code, shown on the patient's
/// phone, and closes with the code.
class ScanAccessCodeView extends StatelessWidget {
  /// Reads a prescription's access code.
  const ScanAccessCodeView({super.key, required this.camera})
    : readsPatient = false;

  /// Reads a patient's QR code, which holds their account ID.
  const ScanAccessCodeView.patient({super.key, required this.camera})
    : readsPatient = true;

  final QrCamera camera;
  final bool readsPatient;

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      decoration: BackgroundDecoration.topShape,
      body: ScanAccessCodeViewBody(camera: camera, readsPatient: readsPatient),
    );
  }
}
