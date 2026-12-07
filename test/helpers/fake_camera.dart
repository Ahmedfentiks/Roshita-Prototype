import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/qr_camera.dart';


/// A camera that sees whatever the test shows it.
class FakeQrCamera implements QrCamera {
  @override
  bool isSupported = true;
  QrCameraProblem? problem;

  /// How many times a camera was started.
  var starts = 0;
  ValueChanged<String>? _onCode;

  void show(String text) => _onCode!(text);

  @override
  Widget preview({
    required ValueChanged<String> onCode,
    required Widget Function(QrCameraProblem problem) errorBuilder,
  }) {
    _onCode = onCode;
    return _FakePreview(
      onStart: () => starts++,
      child: switch (problem) {
        final problem? => errorBuilder(problem),
        null => const SizedBox.expand(),
      },
    );
  }
}

class _FakePreview extends StatefulWidget {
  const _FakePreview({required this.onStart, required this.child});

  final VoidCallback onStart;
  final Widget child;

  @override
  State<_FakePreview> createState() => _FakePreviewState();
}

class _FakePreviewState extends State<_FakePreview> {
  @override
  void initState() {
    super.initState();
    widget.onStart();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
