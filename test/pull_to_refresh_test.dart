import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:roshita/core/utils/role_routes/admin_routes.dart';
import 'package:roshita/core/utils/role_routes/pharmacist_routes.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/core/utils/service_locator.dart';
import 'package:roshita/features/onboarding/domain/repos/onboarding_repo.dart';

import 'helpers/fake_api.dart';
import 'helpers/admin_panel_samples.dart';
import 'helpers/sample_backend.dart';
import 'helpers/screen_actions.dart';
import 'helpers/test_app.dart';

const _patient = '6f1c2a4e-8d3b-4c1f-9a7e-2b5d8c0e1f34';
const _links = '/api/doctor-patient-relationships';
const _pharmacists = '/api/pharmacists/patients/$_patient';
const _sent = '/api/alternative-suggestions/created-by-me';
const _toReview = '/api/alternative-suggestions/pending-review';
const _suggestions = '/api/prescription-items/77/alternative-suggestions';
const _erasures = '/api/admin/walk-ins/erasure-requests';

const _suggestion = {
  'id': 4,
  'prescriptionId': 31,
  'prescriptionItemId': 77,
  'originalDrugName': 'Amoxicillin',
  'proposedDrugName': 'Cefalexin',
  'reason': 'Out of stock',
  'status': 'Pending',
  'createdByName': 'Omar Nabil',
  'createdAt': '2026-11-29T09:41:00',
};

void _get(String path, Object body) =>
    fakeApi.on('GET', path, (_) => FakeResponse.ok(body));

Map<String, Object> _page(List<Object> results) => {
  'pageNumber': 1,
  'pageSize': 100,
  'totalCount': results.length,
  'results': results,
};

/// Pulls the page on screen down from where it rests.
Future<void> _pull(WidgetTester tester) async {
  final page = find
      .descendant(
        of: find.byType(RefreshIndicator),
        matching: find.byType(Scrollable),
      )
      .first;
  await tester.fling(page, const Offset(0, 400), 1000);
  await settle(tester);
}

void main() {
  setUp(() async {
    await setUpDependencies();
    SampleBackend.install(fakeApi);
    AdminPanelSamples.install(fakeApi);
    _get('$_pharmacists/profile', {
      'patientId': _patient,
      'fullName': 'Sara Ahmed',
      'approvedAt': '2026-11-28T10:05:00',
      'profile': SampleBackend.profile(),
    });
    _get('$_pharmacists/prescriptions', _page([]));
    _get(_pharmacists, {
      'patientId': _patient,
      'fullName': 'Sara Ahmed',
      'relationshipStatus': 'Pending',
    });
    _get(_sent, _page([_suggestion]));
    _get(_toReview, _page([_suggestion]));
    _get(_suggestions, [_suggestion]);
    _get('/api/alternative-suggestions/4', _suggestion);
    _get('/api/admin/pharmacists/:id', {
      'id': 4,
      'userId': 'user-new-pharmacist',
      'fullName': 'Dr. Hany Saleh',
      'email': 'hany@example.com',
      'specialization': 'Cardiology',
      'licenseNumber': 'EMS-80455',
      'createdAt': '2026-11-28T08:00:00',
      'verificationStatus': 'PendingVerification',
    });
    _get(_erasures, [
      {
        'prescriptionId': 31,
        'eraseAfter': '2027-02-27T10:00:00',
        'erasureRequestedAt': '2026-11-28T10:00:00',
        'erasureReason': 'ConsentWithdrawn',
        'erasedAt': null,
        'auditTrail': <Object>[],
      },
    ]);
    await getIt<OnboardingRepo>().complete();
  });

  const patient = SampleBackend.patientEmail;
  const pharmacist = SampleBackend.pharmacistEmail;
  const doctor = SampleBackend.doctorEmail;
  const admin = SampleBackend.adminEmail;
  const mine = '/api/prescriptions/my';
  const one = '/api/prescriptions/31';
  const safety = '$one/safety-analysis';

  for (final (name, email, location, tab, reads) in [
    ('patient home', patient, AppRouter.homePath, null, mine),
    (
      'patient prescriptions',
      patient,
      AppRouter.homePath,
      'Prescriptions',
      mine,
    ),
    ('patient medications', patient, AppRouter.homePath, 'Medications', mine),
    (
      'patient prescription',
      patient,
      AppRouter.prescriptionPath('31'),
      null,
      one,
    ),
    ('medication details', patient, AppRouter.medicationPath('77'), null, mine),
    (
      'patient safety',
      patient,
      AppRouter.prescriptionSafetyPath('31'),
      null,
      safety,
    ),
    (
      'medical profile',
      patient,
      AppRouter.medicalProfilePath,
      null,
      '/api/PatientProfile/GetMyProfile',
    ),
    (
      'shared patient profile',
      pharmacist,
      PharmacistRoutes.patientPath(_patient),
      null,
      '$_pharmacists/profile',
    ),
    (
      'patient access',
      pharmacist,
      PharmacistRoutes.accessPath(_patient),
      null,
      _pharmacists,
    ),
    (
      'pharmacist safety',
      pharmacist,
      PharmacistRoutes.safetyPath('31'),
      null,
      safety,
    ),
    (
      'pharmacist prescription',
      pharmacist,
      PharmacistRoutes.prescriptionPath('31'),
      null,
      one,
    ),
    (
      'licence application',
      admin,
      AdminRoutes.applicantPath('pharmacist-4'),
      null,
      '/api/admin/pharmacists/4',
    ),
    ('erasure request', admin, AdminRoutes.erasurePath('31'), null, _erasures),
    ('erasure list', admin, AdminRoutes.erasuresPath, null, _erasures),
    (
      'admin dashboard',
      admin,
      AdminRoutes.homePath,
      null,
      '/api/admin/dashboard',
    ),
    ('admin users', admin, AdminRoutes.homePath, 'Users', '/api/admin/users'),
    ('audit log', admin, AdminRoutes.auditPath, null, '/api/admin/audit-logs'),
    (
      'admin account',
      admin,
      AdminRoutes.userPath(AdminPanelSamples.doctorId),
      null,
      '/api/admin/users/${AdminPanelSamples.doctorId}',
    ),
  ]) {
    testWidgets('$name is read again when pulled down', (tester) async {
      await tester.runAsync(() => SampleBackend.signIn(email));
      // Tall enough that most of these pages need no scrolling at all.
      await openApp(tester, location, size: const Size(390, 1600));
      if (tab != null) await tapText(tester, tab);
      expect(find.byType(RefreshIndicator), findsWidgets);

      final before = fakeApi.sent('GET', reads).length;
      expect(before, greaterThan(0));
      await _pull(tester);
      expect(fakeApi.sent('GET', reads).length, greaterThan(before));
      expect(tester.takeException(), isNull);
    });
  }
}
