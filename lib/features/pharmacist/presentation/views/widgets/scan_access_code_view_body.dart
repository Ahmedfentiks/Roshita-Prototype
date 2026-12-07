import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:roshita/core/utils/role_routes/pharmacist_routes.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/theme/status_colors.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/footer_scroll_view.dart';
import 'package:roshita/core/widgets/secondary_button.dart';
import 'package:roshita/core/widgets/status_banner.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/flow_header.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/qr_camera.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/qr_camera_message.dart';
import 'package:roshita/features/pharmacist/presentation/views/helpers/parse_access_code.dart';
import 'package:roshita/features/pharmacist/presentation/views/helpers/parse_patient_code.dart';

/// The content of [ScanAccessCodeView].
class ScanAccessCodeViewBody extends StatefulWidget {
  const ScanAccessCodeViewBody({
    super.key,
    required this.camera,
    required this.readsPatient,
  });

  final QrCamera camera;
  final bool readsPatient;

  @override
  State<ScanAccessCodeViewBody> createState() => _ScanAccessCodeViewBodyState();
}

class _ScanAccessCodeViewBodyState extends State<ScanAccessCodeViewBody> {
  /// A new attempt gets a new camera.
  var _attempt = 0;
  var _hasResult = false;
  var _sawOtherCode = false;

  void _read(String text) {
    // The camera keeps reading while the screen slides away. Closing again then
    // would close the screen underneath.
    final isOnTop = mounted && (ModalRoute.of(context)?.isCurrent ?? false);
    if (_hasResult || !isOnTop) return;

    final code = widget.readsPatient
        ? parsePatientCode(text)
        : parseAccessCode(text);
    if (code == null) {
      if (!_sawOtherCode) setState(() => _sawOtherCode = true);
      return;
    }
    _hasResult = true;
    context.canPop() ? context.pop(code) : context.go(_fallbackPath);
  }

  String get _fallbackPath => widget.readsPatient
      ? PharmacistRoutes.lookupPath
      : PharmacistRoutes.openPath;

  void _close() => context.popOrGo(_fallbackPath);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return FooterScrollView(
      footer: [
        SecondaryButton(
          label: widget.readsPatient
              ? l10n.typeIdInstead
              : l10n.typeCodeInstead,
          leadingIcon: Icons.tag,
          onPressed: _close,
        ),
      ],
      children: [
        FlowHeader(
          title: widget.readsPatient ? l10n.scanPatientQr : l10n.scanAccessCode,
          onBack: _close,
        ),
        Text(
          widget.readsPatient
              ? l10n.scanPatientQrBody
              : l10n.scanAccessCodeHint,
          textAlign: TextAlign.center,
          style: Styles.smallParagraphRegular.copyWith(
            color: context.colors.textMuted,
          ),
        ),
        const SizedBox(height: 16),
        _buildCamera(context),
        if (_sawOtherCode) ...[
          const SizedBox(height: 12),
          Semantics(
            liveRegion: true,
            child: StatusBanner(
              tone: StatusTone.moderate,
              message: widget.readsPatient
                  ? l10n.notPatientCode
                  : l10n.notAccessCode,
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildCamera(BuildContext context) {
    // Small enough to leave the text in sight when the phone is sideways.
    final side = math.min(360.0, MediaQuery.sizeOf(context).height * 0.55);
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: side),
        child: AspectRatio(
          aspectRatio: 1,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: widget.camera.isSupported
                ? KeyedSubtree(
                    key: ValueKey(_attempt),
                    child: widget.camera.preview(
                      onCode: _read,
                      errorBuilder: (problem) => QrCameraMessage(
                        problem: problem,
                        onRetry: () => setState(() => _attempt++),
                      ),
                    ),
                  )
                : const QrCameraMessage(problem: QrCameraProblem.unsupported),
          ),
        ),
      ),
    );
  }
}
