import 'package:flutter/material.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/widgets/app_card.dart';
import 'package:roshita/features/admin/domain/entities/admin_dashboard.dart';

/// A small bar chart with the figure above each bar. The bars share one scale
/// so that they can be compared.
class BarChartCard extends StatelessWidget {
  const BarChartCard({
    super.key,
    required this.title,
    required this.points,
    required this.emptyText,
  });

  static const _height = 96.0;

  final String title;
  final List<ChartPoint> points;
  final String emptyText;

  /// "2026-12-03" shows as "12-03", "2026-12" as "12". Anything else is cut
  /// short.
  static String _short(String label) {
    final isDate = label.length >= 7 && label[4] == '-';
    if (isDate && label.length >= 10) return label.substring(5, 10);
    if (isDate) return label.substring(5, 7);
    return label.length > 4 ? label.substring(0, 4) : label;
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tallest = points.fold<int>(0, (a, b) => b.value > a ? b.value : a);
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            title,
            style: Styles.smallParagraphSemiBold.copyWith(
              color: colors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          if (tallest == 0)
            Text(
              emptyText,
              style: Styles.caption.copyWith(color: colors.textMuted),
            )
          else
            Semantics(
              label: title,
              child: SizedBox(
                height: _height + 48,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: points.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 6),
                  itemBuilder: (context, index) {
                    final point = points[index];
                    final share = point.value / tallest;
                    return SizedBox(
                      width: 28,
                      child: Column(
                        children: [
                          Text(
                            '${point.value}',
                            style: Styles.caption.copyWith(
                              color: colors.textMuted,
                            ),
                          ),
                          const SizedBox(height: 2),
                          // The bar takes what the figures leave, so that
                          // larger text cannot overflow.
                          Expanded(
                            child: Align(
                              alignment: Alignment.bottomCenter,
                              child: FractionallySizedBox(
                                heightFactor: share < 0.03 ? 0.03 : share,
                                child: DecoratedBox(
                                  decoration: BoxDecoration(
                                    color: colors.primary,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: const SizedBox(width: double.infinity),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            _short(point.label),
                            maxLines: 1,
                            overflow: TextOverflow.clip,
                            style: Styles.caption.copyWith(
                              color: colors.textMuted,
                              fontSize: 10,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
        ],
      ),
    );
  }
}
