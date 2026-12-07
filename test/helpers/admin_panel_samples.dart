import 'fake_api.dart';

/// The administrator's dashboard, accounts and audit log, as the server
/// describes them in guides/Admin-Panel.md.
abstract class AdminPanelSamples {
  static const doctorId = 'aaaaaaaa-0000-4000-8000-000000000001';
  static const patientId = 'bbbbbbbb-0000-4000-8000-000000000002';
  static const lockedId = 'cccccccc-0000-4000-8000-000000000003';
  static const _adminId = 'dddddddd-0000-4000-8000-000000000004';

  static const dashboard = {
    'totalUsers': 42,
    'totalPatients': 30,
    'totalDoctors': 8,
    'totalPharmacists': 3,
    'pendingDoctorVerifications': 2,
    'pendingPharmacistVerifications': 1,
    'totalPrescriptions': 120,
    'prescriptionsByStatus': {'Active': 100, 'Cancelled': 20},
    'alternativeSuggestions': {
      'Pending': 4,
      'Approved': 9,
      'Rejected': 2,
      'Cancelled': 1,
    },
    'activeUsers': 27,
    'recentActivities': [_suspended, _deleted],
    'charts': {
      'newUsersPerMonth': [
        {'month': '2026-11', 'patients': 4, 'doctors': 1, 'pharmacists': 0},
        {'month': '2026-12', 'patients': 6, 'doctors': 0, 'pharmacists': 1},
      ],
      'dailyPrescriptions': [
        {'date': '2026-12-01', 'count': 3},
        {'date': '2026-12-02', 'count': 0},
        {'date': '2026-12-03', 'count': 7},
      ],
    },
    'limitations': [
      'Interaction alerts are not stored, so they are not counted.',
    ],
  };

  static const _suspended = {
    'id': 12,
    'occurredAtUtc': '2026-12-04T09:30:00',
    'adminUserId': _adminId,
    'adminDisplayName': 'Test Admin',
    'action': 'UserSuspended',
    'targetType': 'User',
    'targetId': lockedId,
    'previousValue': 'Active',
    'newValue': 'Suspended until 2026-12-11',
    'reason': 'Spam',
  };

  static const _deleted = {
    'id': 11,
    'occurredAtUtc': '2026-12-03T08:00:00',
    'adminUserId': _adminId,
    'adminDisplayName': 'Test Admin',
    'action': 'UserDeleted',
    'targetType': 'User',
    'targetId': null,
    'previousValue': null,
    'newValue': null,
    'reason': null,
  };

  static Map<String, Object?> user(
    String id,
    String name, {
    String role = 'Patient',
    String status = 'Active',
    String? until,
  }) => {
    'userId': id,
    'fullName': name,
    'email': '${name.split(' ').first.toLowerCase()}@example.com',
    'emailConfirmed': true,
    'roles': [role],
    'status': status,
    'suspendedUntilUtc': until,
  };

  static final users = [
    user(doctorId, 'Omar Zaki', role: 'Pharmacist'),
    user(patientId, 'Sara Ahmed'),
    user(
      lockedId,
      'Mona Adel',
      status: 'Suspended',
      until: '2026-12-11T00:00:00',
    ),
  ];

  static Map<String, Object?> details(String id) {
    final found = users.firstWhere((u) => u['userId'] == id);
    final name = '${found['fullName']}'.split(' ');
    return {
      ...found,
      'firstName': name.first,
      'lastName': name.last,
      'hasPassword': true,
      'hasGoogleLogin':
          found['roles'] is List && (found['roles'] as List).contains('Pharmacist'),
      'hasPatientProfile': (found['roles'] as List).contains('Patient'),
      if ((found['roles'] as List).contains('Pharmacist'))
        'pharmacist': {'licenseNumber': 'D-1234', 'verificationStatus': 'Approved'},
    };
  }

  /// Adds every route of the dashboard, accounts and audit log. A suspension,
  /// deactivation and the like answer 204.
  static void install(FakeApi api) {
    api
      ..on(
        'GET',
        '/api/admin/dashboard',
        (_) => const FakeResponse.ok(dashboard),
      )
      ..on('GET', '/api/admin/users', (request) {
        final search = '${request.query['search'] ?? ''}'.toLowerCase();
        final role = request.query['role'];
        final status = request.query['status'];
        final found = [
          for (final u in users)
            if (search.isEmpty ||
                '${u['fullName']}'.toLowerCase().startsWith(search))
              if (role == null || (u['roles'] as List).contains(role))
                if (status == null || u['status'] == status) u,
        ];
        return FakeResponse.ok({
          'pageNumber': 1,
          'pageSize': 20,
          'totalCount': found.length,
          'totalPages': 1,
          'items': found,
        });
      })
      ..on(
        'GET',
        '/api/admin/users/:id',
        (request) => users.any((u) => u['userId'] == request.params['id'])
            ? FakeResponse.ok(details(request.params['id']!))
            : FakeResponse.error(404, 'User not found.'),
      )
      ..on('PUT', '/api/admin/users/:id', (_) => const FakeResponse.noContent())
      ..on(
        'POST',
        '/api/admin/users/:id/activate',
        (_) => const FakeResponse.noContent(),
      )
      ..on(
        'POST',
        '/api/admin/users/:id/deactivate',
        (_) => const FakeResponse.noContent(),
      )
      ..on(
        'POST',
        '/api/admin/users/:id/suspend',
        (_) => const FakeResponse.noContent(),
      )
      ..on(
        'PUT',
        '/api/admin/users/:id/role',
        (_) => const FakeResponse.noContent(),
      )
      ..on(
        'DELETE',
        '/api/admin/users/:id',
        (_) => const FakeResponse.noContent(),
      )
      ..on('GET', '/api/admin/audit-logs', (request) {
        final action = request.query['action'];
        return FakeResponse.ok({
          'pageNumber': 1,
          'pageSize': 20,
          'totalCount': 2,
          'totalPages': 1,
          'items': [
            for (final entry in const [_suspended, _deleted])
              if (action == null || entry['action'] == action) entry,
          ],
        });
      });
  }
}
