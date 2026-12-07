import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:roshita/features/medications/presentation/views/widgets/drug_search_progress.dart';
import 'package:roshita/core/utils/role_routes/pharmacist_routes.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/theme/status_colors.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/app_card.dart';
import 'package:roshita/core/widgets/app_icon.dart';
import 'package:roshita/core/widgets/app_text_field.dart';
import 'package:roshita/core/widgets/footer_scroll_view.dart';
import 'package:roshita/core/widgets/icon_badge.dart';
import 'package:roshita/core/widgets/info_note.dart';
import 'package:roshita/core/widgets/primary_button.dart';
import 'package:roshita/core/widgets/record_card.dart';
import 'package:roshita/core/widgets/search_field.dart';
import 'package:roshita/core/widgets/status_banner.dart';
import 'package:roshita/features/medications/domain/entities/drug.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/flow_header.dart';

/// The content of [AlternativeSearchView].
class AlternativeSearchViewBody extends StatefulWidget {
  const AlternativeSearchViewBody({
    super.key,
    required this.prescriptionId,
    required this.search,
    required this.minQueryLength,
  });

  final String prescriptionId;

  /// Throws nothing: a failed search returns null.
  final Future<List<DrugSummary>?> Function(String query) search;
  final int minQueryLength;

  @override
  State<AlternativeSearchViewBody> createState() =>
      _AlternativeSearchViewBodyState();
}

class _AlternativeSearchViewBodyState extends State<AlternativeSearchViewBody> {
  final _query = TextEditingController();
  final List<DrugSummary> _picked = [];
  List<DrugSummary>? _results;
  var _isLoading = false;
  var _hasFailed = false;

  /// Only the newest search may fill the list.
  var _request = 0;
  Timer? _pause;

  /// Waits for typing to stop before asking the server.
  void _typed(String text) {
    _pause?.cancel();
    // An answer still on its way belongs to older text.
    _request++;
    _pause = Timer(const Duration(milliseconds: 600), () => _search(text));
  }

  @override
  void dispose() {
    _pause?.cancel();
    _query.dispose();
    super.dispose();
  }

  Future<void> _search(String raw) async {
    final query = raw.trim();
    final request = _request;
    if (query.length < widget.minQueryLength) {
      setState(() {
        _results = null;
        _isLoading = false;
        _hasFailed = false;
      });
      return;
    }
    setState(() => _isLoading = true);
    final results = await widget.search(query);
    if (!mounted || request != _request) return;
    setState(() {
      _results = results;
      _hasFailed = results == null;
      _isLoading = false;
    });
  }

  void _pick(DrugSummary drug) => setState(() {
    final known = _picked.indexWhere(
      (picked) => picked.drugBankId == drug.drugBankId,
    );
    if (known >= 0) {
      _picked.removeAt(known);
      return;
    }
    // A third replaces the older of the two.
    if (_picked.length == 2) _picked.removeAt(0);
    _picked.add(drug);
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final results = _results;
    return FooterScrollView(
      footer: [
        if (_picked.length == 2)
          PrimaryButton(
            label: l10n.compare,
            onPressed: () => context.push(
              PharmacistRoutes.comparePath(
                widget.prescriptionId,
                _picked.first.drugBankId,
                _picked.last.drugBankId,
              ),
            ),
          ),
      ],
      children: [
        FlowHeader(
          title: l10n.searchAlternativesTitle,
          subtitle: l10n.searchAlternativesSubtitle,
          onBack: () => context.popOrGo(
            PharmacistRoutes.safetyPath(widget.prescriptionId),
          ),
        ),
        SearchField(
          hint: l10n.searchDrug,
          controller: _query,
          variant: AppTextFieldVariant.pill,
          onChanged: _typed,
        ),
        const SizedBox(height: 12),
        if (_picked.isNotEmpty) ...[
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.selectedToCompare,
                  style: Styles.smallParagraphSemiBold.copyWith(
                    color: colors.textPrimary,
                  ),
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 8,
                  children: [
                    for (final drug in _picked)
                      InputChip(
                        label: Text(drug.name),
                        labelStyle: Styles.caption.copyWith(
                          color: colors.textPrimary,
                        ),
                        backgroundColor: colors.tint,
                        deleteButtonTooltipMessage: l10n.removeItem(drug.name),
                        onDeleted: () => _pick(drug),
                      ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
        ],
        if (_isLoading)
          const DrugSearchProgress(padding: EdgeInsets.all(24))
        else if (_hasFailed)
          StatusBanner(tone: StatusTone.missing, message: l10n.drugSearchFailed)
        else if (results == null)
          InfoNote(text: l10n.typeToSearchDrugs)
        else if (results.isEmpty)
          InfoNote(text: l10n.noMatchingDrug)
        else
          for (final drug in results)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: RecordCard(
                leading: const IconBadge(
                  icon: AppIconData(Icons.medication_outlined),
                  size: 44,
                  iconSize: 22,
                ),
                title: drug.name,
                lines: [?drug.drugType],
                borderColor:
                    _picked.any(
                      (picked) => picked.drugBankId == drug.drugBankId,
                    )
                    ? colors.accent
                    : null,
                onTap: () => _pick(drug),
              ),
            ),
      ],
    );
  }
}
