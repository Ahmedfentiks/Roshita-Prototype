import 'dart:math';

import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/styles.dart';

/// Tabs inside one rounded surface, of equal width unless [sizeToLabels].
class SegmentedControl<T> extends StatelessWidget {
  const SegmentedControl({
    super.key,
    required this.segments,
    required this.selected,
    required this.onSelected,
    this.sizeToLabels = false,
  });

  /// Values with their labels, in display order.
  final Map<T, String> segments;
  final T selected;
  final ValueChanged<T> onSelected;

  /// Gives longer labels more room, so that they keep their text size.
  final bool sizeToLabels;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          for (final MapEntry(:key, :value) in segments.entries)
            Expanded(
              // Short ones keep enough width to be tapped.
              flex: sizeToLabels ? max(value.length, 5) : 1,
              child: Semantics(
                button: true,
                selected: key == selected,
                child: Material(
                  color: key == selected ? colors.primary : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () => onSelected(key),
                    child: Container(
                      constraints: const BoxConstraints(minHeight: 44),
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      alignment: Alignment.center,
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          value,
                          style: Styles.smallParagraphSemiBold.copyWith(
                            color: key == selected
                                ? colors.onPrimary
                                : colors.textPrimary,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
