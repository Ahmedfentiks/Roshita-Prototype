import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/styles.dart';

/// A row of filters that wraps onto more lines on narrow screens.
class FilterPills<T> extends StatelessWidget {
  const FilterPills({
    super.key,
    required this.filters,
    required this.selected,
    required this.onSelected,
    this.compact = false,
  });

  /// Smaller pills, for several that should share one row.
  final bool compact;

  /// Values with their labels, in display order.
  final Map<T, String> filters;
  final T selected;
  final ValueChanged<T> onSelected;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final style = compact
        ? Styles.captionSemiBold
        : Styles.smallParagraphSemiBold;
    return Wrap(
      spacing: compact ? 6 : 8,
      runSpacing: 8,
      children: [
        for (final MapEntry(:key, :value) in filters.entries)
          Semantics(
            button: true,
            selected: key == selected,
            child: Material(
              color: key == selected ? colors.primary : colors.surface,
              shape: const StadiumBorder(),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () => onSelected(key),
                child: Container(
                  constraints: BoxConstraints(minHeight: compact ? 40 : 44),
                  padding: EdgeInsets.symmetric(horizontal: compact ? 12 : 16),
                  child: Center(
                    widthFactor: 1,
                    heightFactor: 1,
                    child: Text(
                      value,
                      style: style.copyWith(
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
      ],
    );
  }
}
