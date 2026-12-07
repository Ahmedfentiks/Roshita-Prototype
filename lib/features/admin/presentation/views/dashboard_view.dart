import 'package:flutter/material.dart';
import 'package:roshita/features/admin/presentation/views/widgets/dashboard_view_body.dart';

/// The administrator's first page: how the app is being used.
class DashboardView extends StatelessWidget {
  const DashboardView({super.key, required this.onShowVerification});

  /// Opens the queue of professionals waiting for review.
  final VoidCallback onShowVerification;

  @override
  Widget build(BuildContext context) {
    return DashboardViewBody(onShowVerification: onShowVerification);
  }
}
