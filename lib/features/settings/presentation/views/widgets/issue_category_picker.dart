import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/assets_data.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/app_card.dart';
import 'package:roshita/core/widgets/app_icon.dart';
import 'package:roshita/features/settings/domain/entities/support_requests.dart';
import 'package:roshita/l10n/app_localizations.dart';

/// A dropdown that opens its options in a card under the field.
class IssueCategoryPicker extends StatefulWidget {
  const IssueCategoryPicker({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final IssueCategory? selected;
  final ValueChanged<IssueCategory> onSelected;

  @override
  State<IssueCategoryPicker> createState() => _IssueCategoryPickerState();
}

class _IssueCategoryPickerState extends State<IssueCategoryPicker> {
  bool _open = false;

  (AppIconData, String) _describe(AppLocalizations l10n, IssueCategory value) =>
      switch (value) {
        IssueCategory.appCrash => (
          const AppIconData(Icons.bug_report_outlined),
          l10n.issueAppCrash,
        ),
        IssueCategory.login => (
          const AppIconData(Icons.person_outline),
          l10n.issueLogin,
        ),
        IssueCategory.missingInfo => (
          const AppIconData(Icons.speaker_notes_off_outlined),
          l10n.issueMissingInfo,
        ),
        IssueCategory.other => (
          const AppIconData(Icons.more_horiz),
          l10n.issueOther,
        ),
      };

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final selected = widget.selected;
    final radius = BorderRadius.circular(16);

    return Column(
      children: [
        Semantics(
          button: true,
          expanded: _open,
          child: InkWell(
            borderRadius: radius,
            onTap: () => setState(() => _open = !_open),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                borderRadius: radius,
                border: Border.all(color: colors.textMuted),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      selected == null
                          ? l10n.selectIssueType
                          : _describe(l10n, selected).$2,
                      style: Styles.paragraphRegular.copyWith(
                        color: selected == null
                            ? colors.textMuted
                            : colors.textPrimary,
                      ),
                    ),
                  ),
                  Icon(
                    _open ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                    color: colors.accent,
                  ),
                ],
              ),
            ),
          ),
        ),
        if (_open) ...[
          const SizedBox(height: 6),
          AppCard(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Column(
              children: [
                for (final category in IssueCategory.values)
                  InkWell(
                    onTap: () {
                      setState(() => _open = false);
                      widget.onSelected(category);
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 8,
                      ),
                      child: Row(
                        children: [
                          AppIcon(
                            data: _describe(l10n, category).$1,
                            size: 18,
                            color: colors.accent,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              _describe(l10n, category).$2,
                              style: Styles.smallParagraphRegular.copyWith(
                                color: colors.textPrimary,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
