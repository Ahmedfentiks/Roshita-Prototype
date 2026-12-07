import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';

/// "All", "Active" and "Previous" tabs over one list of records.
class ActivityTabs<T> extends StatelessWidget {
  const ActivityTabs({
    super.key,
    required this.items,
    required this.isActive,
    required this.itemBuilder,
    required this.emptyText,
  });

  final List<T> items;
  final bool Function(T item) isActive;
  final Widget Function(BuildContext context, T item) itemBuilder;
  final String emptyText;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final groups = [
      items,
      items.where(isActive).toList(),
      items.where((item) => !isActive(item)).toList(),
    ];

    return DefaultTabController(
      length: groups.length,
      child: Column(
        children: [
          TabBar(
            labelStyle: Styles.subtitleSemiBold,
            unselectedLabelStyle: Styles.subtitleMedium,
            labelColor: colors.accent,
            unselectedLabelColor: colors.textMuted,
            indicatorColor: colors.accent,
            indicatorSize: TabBarIndicatorSize.label,
            dividerColor: Colors.transparent,
            labelPadding: const EdgeInsets.symmetric(horizontal: 4),
            // Labels shrink rather than clip on narrow screens.
            tabs: [
              for (final label in [
                l10n.filterAll(groups[0].length),
                l10n.filterActive(groups[1].length),
                l10n.filterPrevious(groups[2].length),
              ])
                Tab(
                  child: FittedBox(fit: BoxFit.scaleDown, child: Text(label)),
                ),
            ],
          ),
          const SizedBox(height: 14),
          // Only the selected group is built, so the page scrolls as a whole.
          Builder(
            builder: (context) {
              final controller = DefaultTabController.of(context);
              return ListenableBuilder(
                listenable: controller,
                builder: (context, _) {
                  final visible = groups[controller.index];
                  if (visible.isEmpty) {
                    return Padding(
                      padding: const EdgeInsets.all(32),
                      child: Text(emptyText, textAlign: TextAlign.center),
                    );
                  }
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (final item in visible)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: itemBuilder(context, item),
                        ),
                    ],
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
