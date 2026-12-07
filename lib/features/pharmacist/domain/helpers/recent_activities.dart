import 'package:roshita/features/pharmacist/domain/entities/pharmacy_patient.dart';
import 'package:roshita/features/pharmacist/domain/entities/recent_activity.dart';

/// The newest access requests.
List<RecentActivity> recentActivities(
  List<SentAccessRequest> requests, {
  int limit = 3,
}) {
  final all = <RecentActivity>[
    for (final request in requests) AccessRequestActivity(request),
  ]..sort((a, b) => b.at.compareTo(a.at));
  return all.take(limit).toList();
}
