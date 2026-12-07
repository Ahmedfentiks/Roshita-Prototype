import 'dart:async';

import 'package:flutter/material.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';

/// A spinner for a drug database request that says, after a while, that the
/// wait is expected and the request is still on its way.
class DrugSearchProgress extends StatefulWidget {
  const DrugSearchProgress({
    super.key,
    this.padding = const EdgeInsets.all(48),
  });

  static const patience = Duration(seconds: 4);

  final EdgeInsetsGeometry padding;

  @override
  State<DrugSearchProgress> createState() => _DrugSearchProgressState();
}

class _DrugSearchProgressState extends State<DrugSearchProgress> {
  late final Timer _timer;
  var _isSlow = false;

  @override
  void initState() {
    super.initState();
    _timer = Timer(
      DrugSearchProgress.patience,
      () => setState(() => _isSlow = true),
    );
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: widget.padding,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Center(child: CircularProgressIndicator()),
          if (_isSlow) ...[
            const SizedBox(height: 12),
            Semantics(
              liveRegion: true,
              child: Text(
                context.l10n.drugSearchSlow,
                textAlign: TextAlign.center,
                style: Styles.smallParagraphRegular.copyWith(
                  color: context.colors.textMuted,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
