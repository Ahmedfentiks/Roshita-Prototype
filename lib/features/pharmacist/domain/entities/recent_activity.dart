import 'package:equatable/equatable.dart';
import 'package:roshita/features/pharmacist/domain/entities/pharmacy_patient.dart';

/// Something the pharmacist sent and may want to follow up.
sealed class RecentActivity extends Equatable {
  const RecentActivity();

  DateTime get at;
}

/// An access request sent to a patient.
final class AccessRequestActivity extends RecentActivity {
  const AccessRequestActivity(this.request);

  final SentAccessRequest request;

  @override
  DateTime get at => request.requestedAt;

  @override
  List<Object?> get props => [request];
}
