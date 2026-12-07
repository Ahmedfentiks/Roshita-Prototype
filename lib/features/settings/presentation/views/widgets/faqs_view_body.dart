import 'package:flutter/material.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/widgets/load_state_view.dart';
import 'package:roshita/core/widgets/screen_header.dart';
import 'package:roshita/core/widgets/scrollable_content.dart';
import 'package:roshita/core/widgets/search_field.dart';
import 'package:roshita/features/settings/domain/entities/faq.dart';
import 'package:roshita/features/settings/presentation/views/widgets/faq_category_card.dart';

/// The content of [FaqsView].
class FaqsViewBody extends StatefulWidget {
  const FaqsViewBody({super.key});

  @override
  State<FaqsViewBody> createState() => _FaqsViewBodyState();
}

class _FaqsViewBodyState extends State<FaqsViewBody> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ScrollableContent(
      children: [
        ScreenHeader(
          title: l10n.faqs,
          subtitle: l10n.faqsSubtitle,
          onBack: () => context.popOrGo(AppRouter.homePath),
        ),
        const SizedBox(height: 24),
        SearchField(
          hint: l10n.searchQuestion,
          onChanged: (query) => setState(() => _query = query),
        ),
        const SizedBox(height: 16),
        LoadStateView<List<FaqCategory>>(
          builder: (_, categories) {
            final visible = [
              for (final category in categories) ?category.matching(_query),
            ];
            if (visible.isEmpty) {
              return Padding(
                padding: const EdgeInsets.all(24),
                child: Center(child: Text(l10n.noQuestionsFound)),
              );
            }
            return Column(
              children: [
                for (final category in visible)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: FaqCategoryCard(
                      // Rebuilt when searching so that matches are open.
                      key: ValueKey((category.topic, _query.isNotEmpty)),
                      category: category,
                      initiallyExpanded: _query.trim().isNotEmpty,
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}
