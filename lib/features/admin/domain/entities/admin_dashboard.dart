import 'package:equatable/equatable.dart';
import 'package:roshita/features/admin/domain/entities/audit_entry.dart';

/// One bar of a chart.
class ChartPoint extends Equatable {
  const ChartPoint({required this.label, required this.value});

  /// A month or a day, as the server wrote it.
  final String label;
  final int value;

  @override
  List<Object?> get props => [label, value];
}

/// The figures on the administrator's first page. Only what the server can
/// count: it says in [limitations] what it cannot.
class AdminDashboard extends Equatable {
  const AdminDashboard({
    required this.totalUsers,
    required this.totalPatients,
    required this.totalPharmacists,
    required this.pendingPharmacists,
    required this.activeUsers,
    required this.totalPrescriptions,
    required this.prescriptionsByStatus,
    required this.suggestionsByStatus,
    required this.newUsersPerMonth,
    required this.dailyPrescriptions,
    required this.recentActivities,
    required this.limitations,
  });

  final int totalUsers;
  final int totalPatients;
  final int totalPharmacists;
  final int pendingPharmacists;

  /// Accounts in use within the last days asked for.
  final int activeUsers;
  final int totalPrescriptions;

  /// By the server's names for the status, such as `Active`.
  final Map<String, int> prescriptionsByStatus;
  final Map<String, int> suggestionsByStatus;

  /// Oldest first.
  final List<ChartPoint> newUsersPerMonth;
  final List<ChartPoint> dailyPrescriptions;
  final List<AuditEntry> recentActivities;

  /// What the server says it cannot count, in English.
  final List<String> limitations;

  int get pendingVerifications => pendingPharmacists;

  @override
  List<Object?> get props => [
    totalUsers,
    totalPatients,
    totalPharmacists,
    pendingPharmacists,
    activeUsers,
    totalPrescriptions,
    prescriptionsByStatus,
    suggestionsByStatus,
    newUsersPerMonth,
    dailyPrescriptions,
    recentActivities,
    limitations,
  ];
}
