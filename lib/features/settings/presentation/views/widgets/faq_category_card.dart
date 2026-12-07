import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/assets_data.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/app_card.dart';
import 'package:roshita/core/widgets/app_icon.dart';
import 'package:roshita/core/widgets/icon_badge.dart';
import 'package:roshita/features/settings/domain/entities/faq.dart';
import 'package:roshita/features/settings/presentation/views/widgets/faq_question_tile.dart';

class FaqCategoryCard extends StatefulWidget {
  const FaqCategoryCard({
    super.key,
    required this.category,
    this.initiallyExpanded = false,
  });

  final FaqCategory category;
  final bool initiallyExpanded;

  @override
  State<FaqCategoryCard> createState() => _FaqCategoryCardState();
}

class _FaqCategoryCardState extends State<FaqCategoryCard> {
  late bool _expanded = widget.initiallyExpanded;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final (icon, title) = switch (widget.category.topic) {
      FaqTopic.account => (
        const AppIconData(Icons.person_outline),
        l10n.sectionAccountAndProfile,
      ),
      FaqTopic.technical => (
        const AppIconData(Icons.settings_outlined),
        l10n.faqTechnical,
      ),
      FaqTopic.general => (
        const AppIconData(Icons.contact_support_outlined),
        l10n.faqGeneral,
      ),
    };

    return AppCard(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          Material(
            color: _expanded ? colors.shape : Colors.transparent,
            child: Semantics(
              expanded: _expanded,
              child: InkWell(
                onTap: () => setState(() => _expanded = !_expanded),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  child: Row(
                    children: [
                      IconBadge(icon: icon, size: 32),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              title,
                              style: Styles.paragraphMedium.copyWith(
                                color: colors.textPrimary,
                              ),
                            ),
                            if (!_expanded)
                              Text(
                                l10n.questionCount(
                                  widget.category.items.length,
                                ),
                                style: Styles.smallParagraphRegular.copyWith(
                                  color: colors.textSecondary,
                                ),
                              ),
                          ],
                        ),
                      ),
                      Icon(
                        _expanded
                            ? Icons.keyboard_arrow_down
                            : Icons.keyboard_arrow_up,
                        color: _expanded ? colors.accent : colors.textMuted,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          if (_expanded)
            for (final (index, item) in widget.category.items.indexed)
              FaqQuestionTile(item: item, showDivider: index > 0),
        ],
      ),
    );
  }
}
