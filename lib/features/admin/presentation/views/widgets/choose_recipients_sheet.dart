import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/errors/failure_messages.dart';
import 'package:roshita/core/manager/paged/paged_cubit.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/widgets/app_text_field.dart';
import 'package:roshita/core/widgets/filter_pills.dart';
import 'package:roshita/core/widgets/loading_placeholder.dart';
import 'package:roshita/core/widgets/primary_button.dart';
import 'package:roshita/core/widgets/search_field.dart';
import 'package:roshita/features/admin/domain/entities/managed_user.dart';
import 'package:roshita/features/admin/domain/repos/admin_panel_repo/admin_panel_repo.dart';
import 'package:roshita/features/admin/presentation/views/helpers/admin_labels.dart';
import 'package:roshita/features/admin/presentation/views/widgets/admin_theme.dart';
import 'package:roshita/features/admin/presentation/views/widgets/empty_list_note.dart';

/// Lets the administrator tick the accounts to write to. Gives back those
/// ticked, or null when the sheet is closed without saying "Done".
Future<List<ManagedUser>?> showChooseRecipientsSheet(
  BuildContext context, {
  required AdminPanelRepo users,
  required List<ManagedUser> chosen,
  required int atMost,
}) => showModalBottomSheet<List<ManagedUser>>(
  context: context,
  isScrollControlled: true,
  useSafeArea: true,
  builder: (_) => AdminTheme(
    child: BlocProvider(
      create: (_) => PagedCubit<ManagedUser, UserFilter>(
        filter: const UserFilter(status: AccountStatus.active),
        loader: (filter, page) async => (await users.getUsers(
          filter,
          page,
        )).map((found) => (items: found.items, hasMore: found.hasMore)),
      )..load(),
      child: _ChooseRecipients(chosen: chosen, atMost: atMost),
    ),
  ),
);

class _ChooseRecipients extends StatefulWidget {
  const _ChooseRecipients({required this.chosen, required this.atMost});

  final List<ManagedUser> chosen;
  final int atMost;

  @override
  State<_ChooseRecipients> createState() => _ChooseRecipientsState();
}

class _ChooseRecipientsState extends State<_ChooseRecipients> {
  /// The server is asked once typing pauses.
  static const _pause = Duration(milliseconds: 400);

  /// Kept across searches, so people can be gathered one name at a time.
  late final _chosen = {for (final user in widget.chosen) user.id: user};
  var _filter = const UserFilter(status: AccountStatus.active);
  Timer? _timer;

  PagedCubit<ManagedUser, UserFilter> get _cubit =>
      context.read<PagedCubit<ManagedUser, UserFilter>>();

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _choose(UserFilter filter) {
    setState(() => _filter = filter);
    _cubit.refilter(filter);
  }

  void _tick(ManagedUser user, bool ticked) => setState(() {
    if (!ticked) {
      _chosen.remove(user.id);
    } else if (_chosen.length < widget.atMost) {
      _chosen[user.id] = user;
    }
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Padding(
      // Above the keyboard.
      padding: EdgeInsets.fromLTRB(
        16,
        16,
        16,
        16 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Column(
        children: [
          Expanded(
            child: ListView(
              children: [
                Text(
                  l10n.chooseRecipients,
                  textAlign: TextAlign.center,
                  style: Styles.subtitleSemiBold.copyWith(
                    color: context.colors.textPrimary,
                  ),
                ),
                const SizedBox(height: 12),
                SearchField(
                  hint: l10n.searchUsersHint,
                  variant: AppTextFieldVariant.pill,
                  onChanged: (text) {
                    _timer?.cancel();
                    _timer = Timer(
                      _pause,
                      () => _choose(_filter.copyWith(search: text)),
                    );
                  },
                ),
                const SizedBox(height: 10),
                FilterPills<String?>(
                  compact: true,
                  filters: {
                    null: l10n.allRoles,
                    for (final role in ['Patient', 'Pharmacist'])
                      role: l10n.accountRoleName(role),
                  },
                  selected: _filter.role,
                  onSelected: (role) =>
                      _choose(_filter.copyWith(role: () => role)),
                ),
                const SizedBox(height: 8),
                BlocBuilder<
                  PagedCubit<ManagedUser, UserFilter>,
                  PagedState<ManagedUser>
                >(builder: _buildList),
              ],
            ),
          ),
          const SizedBox(height: 8),
          PrimaryButton(
            label: l10n.doneWithCount(_chosen.length),
            onPressed: () => Navigator.of(context).pop(_chosen.values.toList()),
          ),
        ],
      ),
    );
  }

  Widget _buildList(BuildContext context, PagedState<ManagedUser> state) {
    final l10n = context.l10n;
    if (state.isLoading) return const LoadingPlaceholder();
    if (state.failure case final failure? when state.items.isEmpty) {
      return Column(
        children: [
          Text(l10n.describe(failure), textAlign: TextAlign.center),
          TextButton(onPressed: _cubit.load, child: Text(l10n.retry)),
        ],
      );
    }
    return Column(
      children: [
        if (state.items.isEmpty) EmptyListNote(text: l10n.noUsersFound),
        for (final user in state.items)
          CheckboxListTile(
            key: ValueKey(user.id),
            value: _chosen.containsKey(user.id),
            onChanged: (ticked) => _tick(user, ticked ?? false),
            contentPadding: EdgeInsets.zero,
            controlAffinity: ListTileControlAffinity.leading,
            title: Text(user.fullName),
            subtitle: Text(
              '${l10n.accountRoleName(user.role)} · \u2066${user.email}\u2069',
            ),
          ),
        if (state.hasMore)
          TextButton(
            onPressed: state.isLoadingMore ? null : _cubit.loadMore,
            child: Text(l10n.showMore),
          ),
      ],
    );
  }
}
