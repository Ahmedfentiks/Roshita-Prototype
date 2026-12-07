import 'package:flutter/material.dart';
import 'package:roshita/core/widgets/app_scaffold.dart';
import 'package:roshita/features/pharmacist/domain/entities/pharmacy_patient.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/access_requests_view_body.dart';

/// The requests sent while the app has been open. Opening one asks the server
/// where it stands.
class AccessRequestsView extends StatelessWidget {
  const AccessRequestsView({
    super.key,
    required this.requests,
    required this.refreshRequests,
    this.pushes,
  });

  final List<SentAccessRequest> Function() requests;

  /// Asks the server where the waiting requests stand. Gives back whether any
  /// of them changed.
  final Future<bool> Function() refreshRequests;
  final Stream<void>? pushes;

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: AccessRequestsViewBody(
        requests: requests,
        refreshRequests: refreshRequests,
        pushes: pushes,
      ),
    );
  }
}
