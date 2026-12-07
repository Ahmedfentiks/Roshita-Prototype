import 'package:roshita/core/widgets/loading_placeholder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/errors/failure_messages.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/widgets/error_banner.dart';
import 'package:roshita/core/widgets/illustrated_message.dart';
import 'package:roshita/features/search/domain/entities/search_result.dart';
import 'package:roshita/features/search/presentation/manager/search/search_cubit.dart';
import 'package:roshita/features/search/presentation/views/widgets/search_result_tile.dart';

/// The waiting, loading, error, empty and results states of a search.
class SearchResultsList extends StatelessWidget {
  const SearchResultsList({
    super.key,
    required this.onSelected,
    this.showPatientName = true,
  });

  final bool showPatientName;

  final ValueChanged<SearchResult> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<SearchCubit>();
    return BlocBuilder<SearchCubit, SearchState>(
      builder: (context, state) => switch (state.status) {
        SearchStatus.waiting => IllustratedMessage(
          icon: Icons.search,
          message: l10n.searchTypeMore(cubit.minLength),
        ),
        SearchStatus.loading => const LoadingPlaceholder(),
        SearchStatus.failed => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ErrorBanner(message: l10n.describe(state.failure!)),
            TextButton(onPressed: cubit.refresh, child: Text(l10n.retry)),
          ],
        ),
        SearchStatus.loaded when state.results.isEmpty => IllustratedMessage(
          icon: Icons.search,
          notFound: true,
          title: l10n.searchNoResults,
          message: state.query.trim().isEmpty
              ? l10n.searchNothingYet
              : l10n.searchNoResultsBody,
        ),
        SearchStatus.loaded => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final result in state.results)
              SearchResultTile(
                result: result,
                showPatientName: showPatientName,
                onTap: () => onSelected(result),
              ),
          ],
        ),
      },
    );
  }
}
