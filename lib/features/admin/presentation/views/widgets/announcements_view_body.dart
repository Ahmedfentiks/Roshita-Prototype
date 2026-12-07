import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:roshita/core/errors/failure_messages.dart';
import 'package:roshita/core/manager/paged/paged_cubit.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/role_routes/admin_routes.dart';
import 'package:roshita/core/widgets/app_icon.dart';
import 'package:roshita/core/widgets/icon_badge.dart';
import 'package:roshita/core/widgets/loading_placeholder.dart';
import 'package:roshita/core/widgets/primary_button.dart';
import 'package:roshita/core/widgets/record_card.dart';
import 'package:roshita/core/widgets/scrollable_content.dart';
import 'package:roshita/features/admin/domain/entities/announcement.dart';
import 'package:roshita/features/admin/presentation/views/helpers/admin_labels.dart';
import 'package:roshita/features/admin/presentation/views/widgets/admin_header.dart';
import 'package:roshita/features/admin/presentation/views/widgets/empty_list_note.dart';

/// The content of [AnnouncementsView].
class AnnouncementsViewBody extends StatelessWidget {
  const AnnouncementsViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return RefreshIndicator(
      onRefresh: context.read<PagedCubit<Announcement, Object?>>().load,
      child: ScrollableContent(
        alwaysScrollable: true,
        children: [
          AdminHeader(title: l10n.announcementsTitle),
          PrimaryButton(
            label: l10n.newAnnouncement,
            onPressed: () => context.push(AdminRoutes.announcePath),
          ),
          const SizedBox(height: 16),
          BlocBuilder<
            PagedCubit<Announcement, Object?>,
            PagedState<Announcement>
          >(builder: _buildList),
        ],
      ),
    );
  }

  Widget _buildList(BuildContext context, PagedState<Announcement> state) {
    final l10n = context.l10n;
    final cubit = context.read<PagedCubit<Announcement, Object?>>();
    if (state.isLoading) return const LoadingPlaceholder();
    if (state.failure case final failure? when state.items.isEmpty) {
      return Column(
        children: [
          Text(l10n.describe(failure), textAlign: TextAlign.center),
          TextButton(onPressed: cubit.load, child: Text(l10n.retry)),
        ],
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (state.items.isEmpty) EmptyListNote(text: l10n.noAnnouncements),
        for (final item in state.items)
          Padding(
            key: ValueKey(item.id),
            padding: const EdgeInsets.only(bottom: 12),
            child: RecordCard(
              leading: const IconBadge(
                icon: AppIconData(Icons.campaign_outlined),
                size: 44,
                iconSize: 22,
              ),
              title: item.title,
              lines: [
                item.body,
                l10n.sentToAudience(l10n.audienceName(item.audience)),
                l10n.recipientsCount(item.recipientCount),
                context.formatMoment(item.createdAt.toLocal()),
              ],
              onTap: () => context.push(AdminRoutes.announcementPath(item.id)),
            ),
          ),
        if (state.hasMore)
          Center(
            child: TextButton(
              onPressed: state.isLoadingMore ? null : cubit.loadMore,
              child: Text(l10n.showMore),
            ),
          ),
      ],
    );
  }
}
