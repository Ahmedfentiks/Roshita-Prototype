import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/widgets/roshi_avatar.dart';

/// Roshi's bubble while a reply is being written: three dots that rise in turn.
class TypingIndicator extends StatefulWidget {
  const TypingIndicator({super.key});

  static const period = Duration(milliseconds: 1200);

  @override
  State<TypingIndicator> createState() => _TypingIndicatorState();
}

class _TypingIndicatorState extends State<TypingIndicator>
    with SingleTickerProviderStateMixin {
  late final _wave = AnimationController(
    vsync: this,
    duration: TypingIndicator.period,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // The dots rest when the device asks for less motion.
    if (MediaQuery.disableAnimationsOf(context)) {
      _wave.stop();
    } else if (!_wave.isAnimating) {
      _wave.repeat();
    }
  }

  @override
  void dispose() {
    _wave.dispose();
    super.dispose();
  }

  /// How high a dot is, from 0 to 1. Each one follows the one before it.
  double _lift(int dot) {
    final phase = (_wave.value - dot * 0.18) % 1;
    return phase < 0.5 ? math.sin(phase * 2 * math.pi) : 0;
  }

  Widget _dot(int index, Color color) => AnimatedBuilder(
    animation: _wave,
    builder: (_, _) {
      final lift = _lift(index);
      return Transform.translate(
        offset: Offset(0, -5 * lift),
        child: Opacity(
          opacity: 0.4 + 0.6 * lift,
          child: DecoratedBox(
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            child: const SizedBox.square(dimension: 9),
          ),
        ),
      );
    },
  );

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Semantics(
      // Read out in words: the dots say nothing to a screen reader.
      label: context.l10n.assistantTyping,
      liveRegion: true,
      child: ExcludeSemantics(
        child: Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: Row(
            children: [
              const RoshiAvatar(size: 48),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 18,
                ),
                decoration: BoxDecoration(
                  color: colors.assistantBubble,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    for (var i = 0; i < 3; i++) ...[
                      if (i > 0) const SizedBox(width: 6),
                      _dot(i, colors.accent),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
