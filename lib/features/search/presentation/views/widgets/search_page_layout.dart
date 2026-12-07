import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/widgets/app_text_field.dart';
import 'package:roshita/core/widgets/filter_pills.dart';
import 'package:roshita/core/widgets/screen_header.dart';
import 'package:roshita/core/widgets/scrollable_content.dart';
import 'package:roshita/core/widgets/search_field.dart';
import 'package:roshita/features/search/domain/entities/search_result.dart';
import 'package:roshita/features/search/domain/entities/search_scope.dart';
import 'package:roshita/features/search/presentation/manager/search/search_cubit.dart';
import 'package:roshita/features/search/presentation/views/helpers/search_labels.dart';
import 'package:roshita/features/search/presentation/views/widgets/search_results_list.dart';

/// The layout every role's search shares: a field, what to look through, and
/// the matches.
class SearchPageLayout extends StatelessWidget {
  const SearchPageLayout({
    super.key,
    required this.hint,
    required this.onBack,
    required this.onSelected,
    this.above,
    this.showPatientName = true,
  });

  final bool showPatientName;

  final String hint;
  final VoidCallback onBack;
  final ValueChanged<SearchResult> onSelected;

  /// What a role adds above the matches of a scope.
  final List<Widget> Function(SearchScope scope)? above;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<SearchCubit>();
    return RefreshIndicator(
      onRefresh: cubit.refresh,
      child: ScrollableContent(
        alwaysScrollable: true,
        children: [
          ScreenHeader(title: l10n.search, onBack: onBack),
          const SizedBox(height: 16),
          SearchField(
            hint: hint,
            variant: AppTextFieldVariant.pill,
            onChanged: cubit.changeQuery,
          ),
          const SizedBox(height: 12),
          BlocSelector<SearchCubit, SearchState, SearchScope>(
            selector: (state) => state.scope,
            builder: (context, scope) => Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // One scope leaves nothing to choose.
                if (cubit.scopes.length > 1) ...[
                  FilterPills<SearchScope>(
                    filters: {
                      for (final scope in cubit.scopes)
                        scope: l10n.searchScopeLabel(scope),
                    },
                    selected: scope,
                    onSelected: cubit.changeScope,
                  ),
                  const SizedBox(height: 12),
                ],
                ...?above?.call(scope),
              ],
            ),
          ),
          SearchResultsList(
            onSelected: onSelected,
            showPatientName: showPatientName,
          ),
        ],
      ),
    );
  }
}
