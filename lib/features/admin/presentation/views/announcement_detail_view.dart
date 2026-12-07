import 'package:flutter/material.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/features/admin/domain/entities/announcement.dart';
import 'package:roshita/features/admin/presentation/views/widgets/admin_record_page.dart';
import 'package:roshita/features/admin/presentation/views/widgets/announcement_detail_view_body.dart';

/// One announcement and how its delivery went.
class AnnouncementDetailView extends StatelessWidget {
  const AnnouncementDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return AdminRecordPage<AnnouncementDelivery>(
      title: context.l10n.announcementTitle,
      builder: (delivery) => AnnouncementDetailViewBody(delivery: delivery),
    );
  }
}
