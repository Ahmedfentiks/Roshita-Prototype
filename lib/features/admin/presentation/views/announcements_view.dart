import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/manager/paged/paged_cubit.dart';
import 'package:roshita/core/utils/role_routes/admin_routes.dart';
import 'package:roshita/core/widgets/app_scaffold.dart';
import 'package:roshita/core/widgets/refresh_on_return.dart';
import 'package:roshita/features/admin/domain/entities/announcement.dart';
import 'package:roshita/features/admin/presentation/views/widgets/admin_theme.dart';
import 'package:roshita/features/admin/presentation/views/widgets/announcements_view_body.dart';

/// What was announced, and the way to announce something new.
class AnnouncementsView extends StatelessWidget {
  const AnnouncementsView({super.key});

  @override
  Widget build(BuildContext context) {
    return RefreshOnReturn(
      path: AdminRoutes.announcementsPath,
      // One may just have been sent.
      onReturn: context.read<PagedCubit<Announcement, Object?>>().load,
      child: const AdminTheme(
        child: AppScaffold(body: AnnouncementsViewBody()),
      ),
    );
  }
}
