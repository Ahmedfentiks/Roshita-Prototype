import 'package:equatable/equatable.dart';

/// What an administrator did, by the server's names.
const auditActions = [
  'UserActivated',
  'UserDeactivated',
  'UserSuspended',
  'UserRoleChanged',
  'UserUpdated',
  'UserDeleted',
  'PharmacistApproved',
  'PharmacistRejected',
  'NotificationBroadcastSent',
];

/// One line of the audit log. It holds no personal data: a name change says
/// which fields changed, and a deleted account has no target.
class AuditEntry extends Equatable {
  const AuditEntry({
    required this.id,
    required this.occurredAt,
    required this.adminName,
    required this.action,
    this.previousValue,
    this.newValue,
    this.reason,
  });

  final String id;
  final DateTime occurredAt;

  /// The name the administrator had at the time.
  final String adminName;

  /// The server's name for it, such as `UserSuspended`.
  final String action;
  final String? previousValue;
  final String? newValue;
  final String? reason;

  @override
  List<Object?> get props => [
    id,
    occurredAt,
    adminName,
    action,
    previousValue,
    newValue,
    reason,
  ];
}
