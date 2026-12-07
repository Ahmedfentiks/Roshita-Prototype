import 'package:flutter/material.dart';
import 'package:roshita/features/app_status/domain/entities/app_status.dart';
import 'package:roshita/features/app_status/presentation/views/widgets/service_closed_view_body.dart';

/// Covers the app while the server does not serve it: maintenance, or a
/// version that is too old.
class ServiceClosedView extends StatelessWidget {
  const ServiceClosedView({
    super.key,
    required this.status,
    required this.isChecking,
    required this.onRetry,
    required this.onSignIn,
  });

  final AppStatus status;
  final bool isChecking;
  final VoidCallback onRetry;

  /// Null where logging in could not help.
  final VoidCallback? onSignIn;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ServiceClosedViewBody(
          status: status,
          isChecking: isChecking,
          onRetry: onRetry,
          onSignIn: onSignIn,
        ),
      ),
    );
  }
}
