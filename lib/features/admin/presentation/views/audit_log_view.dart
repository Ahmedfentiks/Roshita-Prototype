import 'package:flutter/material.dart';
import 'package:roshita/core/widgets/app_scaffold.dart';
import 'package:roshita/features/admin/presentation/views/widgets/admin_theme.dart';
import 'package:roshita/features/admin/presentation/views/widgets/audit_log_view_body.dart';

/// What administrators changed, newest first.
class AuditLogView extends StatelessWidget {
  const AuditLogView({super.key});

  @override
  Widget build(BuildContext context) {
    return const AdminTheme(child: AppScaffold(body: AuditLogViewBody()));
  }
}
