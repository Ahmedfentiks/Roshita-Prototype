import 'package:flutter/material.dart';
import 'package:roshita/core/widgets/app_scaffold.dart';
import 'package:roshita/features/admin/domain/repos/admin_panel_repo/admin_panel_repo.dart';
import 'package:roshita/features/admin/domain/usecases/send_announcement_use_case.dart';
import 'package:roshita/features/admin/presentation/views/widgets/admin_theme.dart';
import 'package:roshita/features/admin/presentation/views/widgets/new_announcement_view_body.dart';

/// Writing and sending one announcement.
class NewAnnouncementView extends StatelessWidget {
  const NewAnnouncementView({
    super.key,
    required this.send,
    required this.users,
  });

  final SendAnnouncementUseCase send;

  /// Where "Selected users" are chosen from.
  final AdminPanelRepo users;

  @override
  Widget build(BuildContext context) {
    return AdminTheme(
      child: AppScaffold(
        body: NewAnnouncementViewBody(send: send, users: users),
      ),
    );
  }
}
