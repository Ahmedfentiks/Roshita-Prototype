import 'package:flutter/material.dart';
import 'package:roshita/core/widgets/app_background.dart';
import 'package:roshita/core/widgets/app_scaffold.dart';
import 'package:roshita/features/notifications/presentation/views/widgets/notifications_view_body.dart';

/// The notification inbox. Its settings live on a separate screen.
class NotificationsView extends StatelessWidget {
  const NotificationsView({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      decoration: BackgroundDecoration.corners,
      body: const NotificationsViewBody(),
    );
  }
}
