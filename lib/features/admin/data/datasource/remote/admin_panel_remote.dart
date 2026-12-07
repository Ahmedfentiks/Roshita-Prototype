import 'package:roshita/core/utils/network/api_client.dart';
import 'package:roshita/core/utils/network/json_utils.dart';
import 'package:roshita/features/admin/domain/entities/admin_dashboard.dart';
import 'package:roshita/features/admin/domain/entities/audit_entry.dart';
import 'package:roshita/features/admin/domain/entities/managed_user.dart';
import 'package:roshita/features/admin/domain/entities/result_page.dart';

/// The administrator endpoints for the dashboard, accounts and audit log
/// (guides/Admin-Panel.md).
class AdminPanelRemote {
  const AdminPanelRemote({required this.apiClient});

  static const pageSize = 20;

  final ApiClient apiClient;

  static String _user(String id) =>
      '/api/admin/users/${Uri.encodeComponent(id)}';

  Future<AdminDashboard> fetchDashboard() async {
    final json = Json.map(await apiClient.get('/api/admin/dashboard'));
    final charts = json['charts'] is Map ? Json.map(json['charts']) : const {};
    return AdminDashboard(
      totalUsers: _count(json['totalUsers']),
      totalPatients: _count(json['totalPatients']),
      totalPharmacists: _count(json['totalPharmacists']),
      pendingPharmacists: _count(json['pendingPharmacistVerifications']),
      activeUsers: _count(json['activeUsers']),
      totalPrescriptions: _count(json['totalPrescriptions']),
      prescriptionsByStatus: _counts(json['prescriptionsByStatus']),
      suggestionsByStatus: _counts(json['alternativeSuggestions']),
      newUsersPerMonth: _points(charts['newUsersPerMonth']),
      dailyPrescriptions: _points(charts['dailyPrescriptions']),
      recentActivities: [
        for (final entry in _list(json['recentActivities'])) _entry(entry),
      ],
      limitations: [
        for (final text in _list(json['limitations']))
          if (text case final String line) line,
      ],
    );
  }

  Future<ResultPage<ManagedUser>> fetchUsers(
    UserFilter filter,
    int page,
  ) async {
    final json = Json.map(
      await apiClient.get(
        '/api/admin/users',
        query: {
          if (filter.search.trim().isNotEmpty) 'search': filter.search.trim(),
          'role': ?filter.role,
          if (filter.status case final status?) 'status': _statusName(status),
          'pageNumber': page,
          'pageSize': pageSize,
        },
      ),
    );
    return _page(json, [
      for (final item in Json.list(json['items'])) _summary(item),
    ]);
  }

  Future<ManagedUserDetails> fetchUser(String id) async {
    final json = Json.map(await apiClient.get(_user(id)));
    final summary = _summary(json);
    final professional = json['doctor'] ?? json['pharmacist'];
    return ManagedUserDetails(
      id: summary.id,
      fullName: summary.fullName,
      email: summary.email,
      emailConfirmed: summary.emailConfirmed,
      roles: summary.roles,
      status: summary.status,
      suspendedUntil: summary.suspendedUntil,
      firstName: json['firstName'] as String? ?? '',
      lastName: json['lastName'] as String? ?? '',
      hasPassword: json['hasPassword'] as bool? ?? false,
      hasGoogleLogin: json['hasGoogleLogin'] as bool? ?? false,
      hasPatientProfile: json['hasPatientProfile'] as bool? ?? false,
      professional: professional is Map
          ? ProfessionalSummary(
              licenceNumber: professional['licenseNumber'] as String? ?? '',
              verificationStatus:
                  professional['verificationStatus'] as String? ?? '',
            )
          : null,
    );
  }

  Future<void> rename(
    String id, {
    required String firstName,
    required String lastName,
  }) => apiClient.put(
    _user(id),
    body: {
      'firstName': firstName,
      if (lastName.isNotEmpty) 'lastName': lastName,
    },
  );

  Future<void> activate(String id) => apiClient.post('${_user(id)}/activate');

  Future<void> deactivate(String id, {String? reason}) =>
      apiClient.post('${_user(id)}/deactivate', body: {'reason': ?reason});

  Future<void> suspend(String id, {required DateTime until, String? reason}) =>
      apiClient.post(
        '${_user(id)}/suspend',
        body: {'untilUtc': until.toUtc().toIso8601String(), 'reason': ?reason},
      );

  Future<void> changeRole(String id, {required String role, String? reason}) =>
      apiClient.put(
        '${_user(id)}/role',
        body: {'role': role, 'reason': ?reason},
      );

  /// The request carries a body, which the server needs to see.
  Future<void> deleteUser(String id, {String? reason}) => apiClient.delete(
    _user(id),
    body: {'confirmation': 'DELETE', 'reason': ?reason},
  );

  Future<ResultPage<AuditEntry>> fetchAuditLog(String? action, int page) async {
    final json = Json.map(
      await apiClient.get(
        '/api/admin/audit-logs',
        query: {'action': ?action, 'pageNumber': page, 'pageSize': pageSize},
      ),
    );
    return _page(json, [
      for (final item in Json.list(json['items'] ?? json['results']))
        _entry(item),
    ]);
  }

  static ResultPage<T> _page<T>(Map<String, dynamic> json, List<T> items) {
    final number = json['pageNumber'] as num?;
    final pages = json['totalPages'] as num?;
    return ResultPage(
      items: items,
      // Without a count, a full page means there may be another.
      hasMore: number != null && pages != null
          ? number < pages
          : items.length >= pageSize,
    );
  }

  static ManagedUser _summary(Map<String, dynamic> json) {
    final until = Json.utcOrNull(json['suspendedUntilUtc']);
    return ManagedUser(
      id: Json.id(json['userId']),
      fullName: json['fullName'] as String? ?? '',
      email: json['email'] as String? ?? '',
      emailConfirmed: json['emailConfirmed'] as bool? ?? false,
      roles: Json.strings(json['roles']),
      status: switch ('${json['status']}'.toLowerCase()) {
        'suspended' => AccountStatus.suspended,
        'deactivated' => AccountStatus.deactivated,
        _ => AccountStatus.active,
      },
      suspendedUntil: until,
    );
  }

  static String _statusName(AccountStatus status) => switch (status) {
    AccountStatus.active => 'Active',
    AccountStatus.suspended => 'Suspended',
    AccountStatus.deactivated => 'Deactivated',
  };

  static AuditEntry _entry(Map<String, dynamic> json) => AuditEntry(
    id: Json.id(json['id']),
    occurredAt: Json.utc(json['occurredAtUtc']),
    adminName: json['adminDisplayName'] as String? ?? '',
    action: json['action'] as String? ?? '',
    previousValue: json['previousValue'] as String?,
    newValue: json['newValue'] as String?,
    reason: json['reason'] as String?,
  );

  static List<dynamic> _list(Object? value) => value is List ? value : const [];

  static int _count(Object? value) => (value as num?)?.toInt() ?? 0;

  /// A name with its count, from either a map such as `{"Active": 3}` or a
  /// list such as `[{"status": "Active", "count": 3}]`.
  static Map<String, int> _counts(Object? value) {
    if (value is Map) {
      return {
        for (final MapEntry(:key, value: count) in value.entries)
          if (count is num) '$key': count.toInt(),
      };
    }
    return {for (final point in _points(value)) point.label: point.value};
  }

  /// A label with its number, from a list of maps. The label is the first
  /// text in each, and the number the first count the server named.
  static List<ChartPoint> _points(Object? value) => [
    for (final item in _list(value))
      if (item is Map) _point(item),
  ];

  static ChartPoint _point(Map<dynamic, dynamic> item) {
    final label = item.values.whereType<String>().firstOrNull ?? '';
    final number = [
      'count',
      'value',
      'total',
    ].map((key) => item[key]).whereType<num>().firstOrNull;
    // A month may name how many of each kind joined: they add up.
    final sum = item.values.whereType<num>().fold<num>(0, (a, b) => a + b);
    return ChartPoint(label: label, value: (number ?? sum).toInt());
  }
}
