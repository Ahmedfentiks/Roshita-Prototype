import 'package:flutter/material.dart';
import 'package:roshita/core/widgets/app_background.dart';
import 'package:roshita/core/widgets/app_scaffold.dart';
import 'package:roshita/features/settings/presentation/views/widgets/report_issue_view_body.dart';

class ReportIssueView extends StatelessWidget {
  const ReportIssueView({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      decoration: BackgroundDecoration.corners,
      body: const ReportIssueViewBody(),
    );
  }
}
