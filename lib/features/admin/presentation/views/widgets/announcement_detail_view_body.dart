import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/manager/load/load_cubit.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/theme/status_colors.dart';
import 'package:roshita/core/widgets/footer_scroll_view.dart';
import 'package:roshita/core/widgets/status_banner.dart';
import 'package:roshita/features/admin/domain/entities/announcement.dart';
import 'package:roshita/features/admin/presentation/views/helpers/admin_labels.dart';
import 'package:roshita/features/admin/presentation/views/widgets/admin_header.dart';
import 'package:roshita/features/admin/presentation/views/widgets/review_stats.dart';

/// The content of [AnnouncementDetailView], once the record is there.
class AnnouncementDetailViewBody extends StatelessWidget {
  const AnnouncementDetailViewBody({super.key, required this.delivery});

  final AnnouncementDelivery delivery;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final item = delivery.announcement;
    return FooterScrollView(
      onRefresh: context.read<LoadCubit<AnnouncementDelivery>>().load,
      children: [
        AdminHeader(title: l10n.announcementTitle),
        StatusBanner(
          tone: StatusTone.minor,
          title: item.title,
          message: item.body,
        ),
        const SizedBox(height: 8),
        Text(
          [
            l10n.sentToAudience(l10n.audienceName(item.audience)),
            l10n.auditBy(item.sentByName),
            context.formatMoment(item.createdAt.toLocal()),
          ].join('\n'),
        ),
        const SizedBox(height: 16),
        ReviewStats(
          stats: [
            (
              count: item.recipientCount,
              label: l10n.deliveryRecipients,
              tone: StatusTone.minor,
            ),
            (
              count: delivery.read,
              label: l10n.deliveryRead,
              tone: StatusTone.safe,
            ),
            (
              count: delivery.sent,
              label: l10n.deliveryPushed,
              tone: StatusTone.safe,
            ),
          ],
        ),
        const SizedBox(height: 12),
        ReviewStats(
          stats: [
            (
              count: delivery.pending,
              label: l10n.deliveryPending,
              tone: StatusTone.moderate,
            ),
            (
              count: delivery.noDevices,
              label: l10n.deliveryNoPhone,
              tone: StatusTone.missing,
            ),
            (
              count: delivery.failed,
              label: l10n.deliveryFailed,
              tone: StatusTone.critical,
            ),
          ],
        ),
      ],
    );
  }
}
