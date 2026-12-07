import 'package:flutter/material.dart';
import 'package:roshita/features/pharmacist/domain/entities/pharmacy_patient.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/pharmacist_dashboard_view_body.dart';

/// The pharmacist's home: shortcuts, recent patients and what was sent.
class PharmacistDashboardView extends StatelessWidget {
  const PharmacistDashboardView({
    super.key,
    required this.requests,
    required this.onRefreshRequests,
  });

  /// Access requests sent while the app has been open.
  final List<SentAccessRequest> requests;

  /// Reads the waiting requests again when the page is pulled down.
  final Future<void> Function() onRefreshRequests;

  @override
  Widget build(BuildContext context) {
    return PharmacistDashboardViewBody(
      requests: requests,
      onRefreshRequests: onRefreshRequests,
    );
  }
}
