import 'package:flutter/material.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/features/admin/domain/entities/managed_user.dart';
import 'package:roshita/features/admin/domain/usecases/manage_user_use_case.dart';
import 'package:roshita/features/admin/presentation/views/widgets/admin_record_page.dart';
import 'package:roshita/features/admin/presentation/views/widgets/user_detail_view_body.dart';

/// One account, and what an administrator may do to it.
class UserDetailView extends StatelessWidget {
  const UserDetailView({super.key, required this.manage});

  final ManageUserUseCase manage;

  @override
  Widget build(BuildContext context) {
    return AdminRecordPage<ManagedUserDetails>(
      title: context.l10n.accountDetailsTitle,
      builder: (user) => UserDetailViewBody(user: user, manage: manage),
    );
  }
}
