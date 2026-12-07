import 'package:roshita/core/widgets/loading_placeholder.dart';

import 'dart:async';

import 'package:dartz/dartz.dart' show Either;
import 'package:flutter/material.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/app_card.dart';
import 'package:roshita/core/widgets/choice_pill.dart';
import 'package:roshita/core/widgets/search_field.dart';
import 'package:roshita/features/patient_profile/domain/entities/medical_profile.dart';

/// The chosen items as pills that remove themselves when tapped, and a search
/// of the server's catalogue to add more. Something the catalogue lacks can be
/// added as typed.
class CatalogPicker extends StatefulWidget {
  const CatalogPicker({
    super.key,
    required this.selected,
    required this.search,
    required this.onSelected,
    required this.onTyped,
    required this.onRemoved,
    required this.hint,
  });

  /// The names already chosen.
  final List<String> selected;
  final Future<Either<Failure, List<CatalogEntry>>> Function(String) search;
  final ValueChanged<CatalogEntry> onSelected;
  final ValueChanged<String> onTyped;
  final ValueChanged<int> onRemoved;
  final String hint;

  @override
  State<CatalogPicker> createState() => _CatalogPickerState();
}

class _CatalogPickerState extends State<CatalogPicker> {
  final _query = TextEditingController();
  Timer? _debounce;
  var _request = 0;
  var _results = const <CatalogEntry>[];
  var _searching = false;
  var _failed = false;

  @override
  void dispose() {
    _debounce?.cancel();
    _query.dispose();
    super.dispose();
  }

  void _onChanged(String text) {
    _debounce?.cancel();
    final query = text.trim();
    if (query.isEmpty) {
      _request++;
      setState(() {
        _results = const [];
        _searching = false;
        _failed = false;
      });
      return;
    }
    setState(() => _searching = true);
    _debounce = Timer(const Duration(milliseconds: 350), () => _run(query));
  }

  Future<void> _run(String query) async {
    final request = ++_request;
    final result = await widget.search(query);
    if (!mounted || request != _request) return;
    setState(() {
      _searching = false;
      _failed = result.isLeft();
      _results = result.getOrElse(() => const []);
    });
  }

  void _clear() {
    _query.clear();
    _onChanged('');
    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final typed = _query.text.trim();
    final isArabic = l10n.localeName == 'ar';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (widget.selected.isNotEmpty) ...[
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final (index, name) in widget.selected.indexed)
                Semantics(
                  hint: l10n.removeItem(name),
                  child: ChoicePill(
                    label: '$name  ×',
                    selected: true,
                    onTap: () => widget.onRemoved(index),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 16),
        ],
        SearchField(
          controller: _query,
          hint: widget.hint,
          onChanged: _onChanged,
        ),
        const SizedBox(height: 8),
        if (_searching)
          const LoadingPlaceholder(
            itemCount: 2,
            padding: EdgeInsets.symmetric(vertical: 8),
          )
        else if (_failed)
          Text(
            l10n.somethingWentWrong,
            style: Styles.smallParagraphRegular.copyWith(
              color: colors.errorText,
            ),
          )
        else if (typed.isNotEmpty)
          AppCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                for (final entry in _results.take(8))
                  ListTile(
                    title: Text(
                      isArabic && (entry.nameAr?.isNotEmpty ?? false)
                          ? entry.nameAr!
                          : entry.name,
                    ),
                    subtitle: entry.category == null
                        ? null
                        : Text(
                            entry.category!,
                            style: Styles.caption.copyWith(
                              color: colors.textMuted,
                            ),
                          ),
                    onTap: () {
                      widget.onSelected(entry);
                      _clear();
                    },
                  ),
                ListTile(
                  leading: Icon(Icons.add, color: colors.accent),
                  title: Text(l10n.addAsTyped(typed)),
                  onTap: () {
                    widget.onTyped(typed);
                    _clear();
                  },
                ),
              ],
            ),
          ),
      ],
    );
  }
}
