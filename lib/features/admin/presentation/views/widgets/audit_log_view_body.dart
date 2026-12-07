import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/errors/failure_messages.dart';
import 'package:roshita/core/manager/paged/paged_cubit.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/widgets/filter_pills.dart';
import 'package:roshita/core/widgets/loading_placeholder.dart';
import 'package:roshita/core/widgets/scrollable_content.dart';
import 'package:roshita/features/admin/domain/entities/audit_entry.dart';
import 'package:roshita/features/admin/presentation/views/helpers/admin_labels.dart';
import 'package:roshita/features/admin/presentation/views/widgets/admin_header.dart';
import 'package:roshita/features/admin/presentation/views/widgets/audit_tile.dart';
import 'package:roshita/features/admin/presentation/views/widgets/empty_list_note.dart';

/// The content of [AuditLogView].
class AuditLogViewBody extends StatefulWidget {
  const AuditLogViewBody({super.key});

  @override
  State<AuditLogViewBody> createState() => _AuditLogViewBodyState();
}

class _AuditLogViewBodyState extends State<AuditLogViewBody> {
  String? _action;

  PagedCubit<AuditEntry, String?> get _cubit =>
      context.read<PagedCubit<AuditEntry, String?>>();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return RefreshIndicator(
      onRefresh: _cubit.load,
      child: ScrollableContent(
        alwaysScrollable: true,
        children: [
          AdminHeader(title: l10n.auditLogTitle),
          Text(l10n.auditLogSubtitle),
          const SizedBox(height: 12),
          FilterPills<String?>(
            compact: true,
            filters: {
              null: l10n.allActions,
              for (final action in auditActions)
                action: l10n.auditActionName(action),
            },
            selected: _action,
            onSelected: (action) {
              setState(() => _action = action);
              _cubit.refilter(action);
            },
          ),
          const SizedBox(height: 12),
          BlocBuilder<PagedCubit<AuditEntry, String?>, PagedState<AuditEntry>>(
            builder: _buildList,
          ),
        ],
      ),
    );
  }

  Widget _buildList(BuildContext context, PagedState<AuditEntry> state) {
    final l10n = context.l10n;
    if (state.isLoading) return const LoadingPlaceholder();
    if (state.failure case final failure? when state.items.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Text(l10n.describe(failure), textAlign: TextAlign.center),
            TextButton(onPressed: _cubit.load, child: Text(l10n.retry)),
          ],
        ),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (state.items.isEmpty) EmptyListNote(text: l10n.noAuditEntries),
        for (final entry in state.items)
          Padding(
            key: ValueKey(entry.id),
            padding: const EdgeInsets.only(bottom: 12),
            child: AuditTile(entry: entry),
          ),
        if (state.hasMore)
          Center(
            child: state.isLoadingMore
                ? const Padding(
                    padding: EdgeInsets.all(12),
                    child: SizedBox.square(
                      dimension: 24,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  )
                : TextButton(
                    onPressed: _cubit.loadMore,
                    child: Text(l10n.showMore),
                  ),
          ),
      ],
    );
  }
}
