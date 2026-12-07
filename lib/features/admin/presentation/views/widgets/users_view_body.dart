import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:roshita/core/errors/failure_messages.dart';
import 'package:roshita/core/manager/paged/paged_cubit.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/role_routes/admin_routes.dart';
import 'package:roshita/core/utils/theme/status_colors.dart';
import 'package:roshita/core/widgets/app_text_field.dart';
import 'package:roshita/core/widgets/filter_pills.dart';
import 'package:roshita/core/widgets/large_header.dart';
import 'package:roshita/core/widgets/loading_placeholder.dart';
import 'package:roshita/core/widgets/scrollable_content.dart';
import 'package:roshita/core/widgets/search_field.dart';
import 'package:roshita/core/widgets/segmented_control.dart';
import 'package:roshita/features/admin/domain/entities/managed_user.dart';
import 'package:roshita/features/admin/presentation/views/helpers/admin_labels.dart';
import 'package:roshita/features/admin/presentation/views/widgets/empty_list_note.dart';
import 'package:roshita/features/admin/presentation/views/widgets/person_card.dart';

/// The content of [UsersView].
class UsersViewBody extends StatefulWidget {
  const UsersViewBody({super.key});

  @override
  State<UsersViewBody> createState() => _UsersViewBodyState();
}

class _UsersViewBodyState extends State<UsersViewBody> {
  /// The server is asked once typing pauses.
  static const _pause = Duration(milliseconds: 400);

  final _search = TextEditingController();
  Timer? _timer;
  var _filter = const UserFilter();

  @override
  void dispose() {
    _timer?.cancel();
    _search.dispose();
    super.dispose();
  }

  PagedCubit<ManagedUser, UserFilter> get _cubit =>
      context.read<PagedCubit<ManagedUser, UserFilter>>();

  void _choose(UserFilter filter) {
    setState(() => _filter = filter);
    _cubit.refilter(filter);
  }

  void _typed(String text) {
    _timer?.cancel();
    _timer = Timer(_pause, () => _choose(_filter.copyWith(search: text)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final filter = _filter;
    return RefreshIndicator(
      onRefresh: _cubit.load,
      child: ScrollableContent(
        alwaysScrollable: true,
        children: [
          const SizedBox(height: 8),
          LargeHeader(title: l10n.usersTitle, subtitle: l10n.usersSubtitle),
          const SizedBox(height: 16),
          SearchField(
            hint: l10n.searchUsersHint,
            controller: _search,
            variant: AppTextFieldVariant.pill,
            onChanged: _typed,
          ),
          const SizedBox(height: 12),
          FilterPills<String?>(
            filters: {
              null: l10n.allRoles,
              for (final role in accountRoles) role: l10n.accountRoleName(role),
            },
            selected: filter.role,
            compact: true,
            onSelected: (role) => _choose(filter.copyWith(role: () => role)),
          ),
          const SizedBox(height: 10),
          SegmentedControl<AccountStatus?>(
            segments: {
              null: l10n.allStatuses,
              for (final status in AccountStatus.values)
                status: l10n.accountStatusName(status),
            },
            selected: filter.status,
            sizeToLabels: true,
            onSelected: (status) =>
                _choose(filter.copyWith(status: () => status)),
          ),
          const SizedBox(height: 12),
          BlocBuilder<
            PagedCubit<ManagedUser, UserFilter>,
            PagedState<ManagedUser>
          >(builder: _buildList),
        ],
      ),
    );
  }

  Widget _buildList(BuildContext context, PagedState<ManagedUser> state) {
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
        if (state.items.isEmpty) EmptyListNote(text: l10n.noUsersFound),
        for (final user in state.items)
          Padding(
            key: ValueKey(user.id),
            padding: const EdgeInsets.only(bottom: 12),
            child: PersonCard(
              name: user.fullName,
              role: l10n.accountRoleName(user.role),
              detail: '\u2066${user.email}\u2069',
              flag: user.status == AccountStatus.active
                  ? null
                  : (
                      label: l10n.accountStatusName(user.status),
                      tone: user.status == AccountStatus.suspended
                          ? StatusTone.moderate
                          : StatusTone.critical,
                    ),
              onTap: () => context.push(AdminRoutes.userPath(user.id)),
            ),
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
