import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/styles.dart';

/// Section names with a line under the chosen one.
class UnderlineTabs<T> extends StatelessWidget {
  const UnderlineTabs({
    super.key,
    required this.tabs,
    required this.selected,
    required this.onSelected,
  });

  /// Values with their labels, in display order.
  final Map<T, String> tabs;
  final T selected;
  final ValueChanged<T> onSelected;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Row(
      children: [
        for (final MapEntry(:key, :value) in tabs.entries)
          Expanded(
            child: Semantics(
              button: true,
              selected: key == selected,
              child: InkWell(
                onTap: () => onSelected(key),
                child: Container(
                  constraints: const BoxConstraints(minHeight: 48),
                  alignment: Alignment.center,
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        width: 2,
                        color: key == selected
                            ? colors.accent
                            : Colors.transparent,
                      ),
                    ),
                  ),
                  // Labels shrink rather than break on narrow screens.
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      value,
                      style: Styles.smallParagraphSemiBold.copyWith(
                        color: key == selected
                            ? colors.accent
                            : colors.textMuted,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
