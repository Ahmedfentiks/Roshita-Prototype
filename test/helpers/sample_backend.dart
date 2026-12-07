import 'package:roshita/core/utils/service_locator.dart';
import 'package:roshita/features/authentication/domain/repos/auth_repo.dart';

import 'fake_api.dart';

/// Responses shaped like the production API's, as its reference documents
/// them. Only what the tests use is answered.
abstract class SampleBackend {
  static const password = 'Str0ngPass!';

  static const patientEmail = 'sara.ahmed@example.com';
  static const pharmacistEmail = 'omar.pharma@example.com';
  static const doctorEmail = 'lina.hassan@example.com';
  static const adminEmail = 'admin@example.com';
  static const unverifiedEmail = 'new.user@example.com';

  static final _roles = {
    patientEmail: ('Patient', 'Sara Ahmed'),
    pharmacistEmail: ('Pharmacist', 'Omar Khaled'),
    doctorEmail: ('Doctor', 'Dr. Lina Hassan'),
    adminEmail: ('Admin', 'Test Admin'),
  };

  /// The patient's account ID, which is also the one in their QR code.
  static const patientGuid = '3f2c9a51-8d0e-4b7a-9c1f-2a6e5d4b3c10';

  static Map<String, dynamic> profile({bool withData = true}) => {
    'patientId': patientGuid,
    'dateOfBirth': '1990-05-14T00:00:00',
    'age': 36,
    'biologicalSex': 'Female',
    'isPregnant': false,
    'allergies': withData
        ? [
            {
              'id': 3,
              'allergenId': 24,
              'allergyName': 'Penicillin',
              'allergyType': 'Drug',
              'severity': 'Severe',
            },
          ]
        : [],
    'conditions': withData
        ? [
            {
              'id': 5,
              'medicationConditionId': null,
              'medicalConditionId': 12,
              'customName': null,
              'conditionName': 'Type 2 Diabetes',
              'isCustom': false,
              'verificationStatus': 0,
            },
          ]
        : [],
    'createdAt': '2026-11-29T10:00:00',
    'updatedAt': '2026-11-29T10:00:00',
  };

  /// The documented sample prescription, issued [daysAgo] days ago.
  static Map<String, dynamic> prescription({
    int id = 31,
    int daysAgo = 0,
    String status = 'Active',
    String dispensing = 'NotDispensed',
    String? accessCode = 'K7M3QX9TB2HP',
    double remaining = 21,
  }) {
    final date = DateTime.now().subtract(Duration(days: daysAgo));
    final day =
        '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}T00:00:00';
    return {
      'id': id,
      'patientId': patientGuid,
      'patientName': 'Sara Ahmed',
      'walkIn': null,
      'doctorProfileId': 4,
      'doctorName': 'Lina Hassan',
      'doctorLicenseNumber': 'MD-88213',
      'isExternalDoctor': false,
      'recordedByRole': 'Doctor',
      'prescriptionDate': day,
      'source': 'DoctorManualEntry',
      'status': status,
      'dispensingStatus': dispensing,
      'notes': null,
      'accessCode': accessCode,
      'accessCodeExpiresAt': null,
      'cancelledAt': null,
      'cancellationReason': null,
      'createdAt': '2026-11-29T10:05:00',
      'items': [
        {
          'id': 77,
          'prescribedDrugName': 'Amoxicillin',
          'drugBankId': 'DB01060',
          'drugBankName': 'Amoxicillin',
          'isVerifiedDrug': true,
          'dosageAmount': 500,
          'doseUnit': 'mg',
          'frequency': 'Every 8 hours',
          'route': 'Oral',
          'durationDays': 7,
          'instructions': 'After meals',
          'quantity': 21,
          'quantityUnit': 'capsule',
          'dispensedQuantity': 21 - remaining,
          'remainingQuantity': remaining,
          'dispensingStatus': dispensing,
        },
      ],
    };
  }

  static Map<String, dynamic> safety() => {
    'prescriptionId': 31,
    'analyzedAt': '2026-11-29T10:06:00Z',
    'hasDetectedRisks': true,
    'allChecksCompleted': false,
    'checks': [
      {
        'checkType': 'Allergy',
        'status': 'RisksDetected',
        'isComplete': true,
        'findings': [
          {
            'findingType': 'ExactAllergyMatch',
            'severity': null,
            'patientReportedSeverity': 'Severe',
            'affectedDrugs': [
              {
                'name': 'Amoxicillin',
                'drugBankId': 'DB01060',
                'prescriptionItemIds': [77],
              },
            ],
            'patientFactor': 'Penicillin',
            'explanation': 'Amoxicillin is a penicillin.',
            'source': 'DrugBank',
          },
        ],
        'missingInformation': [],
        'limitations': [],
      },
      {
        'checkType': 'Pregnancy',
        'status': 'CouldNotComplete',
        'isComplete': false,
        'findings': [],
        'missingInformation': ['Pregnancy status is not recorded.'],
        'limitations': [],
      },
    ],
    'disclaimer': 'Decision support only.',
  };

  static Map<String, dynamic> link({
    int id = 9,
    String status = 'Active',
    String requestedBy = 'Doctor',
  }) => {
    'id': id,
    'doctorProfileId': 4,
    'doctorName': 'Lina Hassan',
    'specialization': 'Internal Medicine',
    'patientId': patientGuid,
    'patientName': 'Sara Ahmed',
    'status': status,
    'requestedBy': requestedBy,
    'createdAt': '2026-11-28T09:00:00',
    'updatedAt': '2026-11-28T09:00:00',
    'respondedAt': null,
  };

  /// Answers log in for the sample accounts, and everything a signed in user
  /// reads on their home screen.
  static void install(FakeApi api, {bool hasProfile = true}) {
    api
      ..on('POST', '/api/Auth/login', (request) {
        final email = request.json['email'] as String?;
        final account = _roles[email];
        if (email == unverifiedEmail && request.json['password'] == password) {
          return FakeResponse.error(
            403,
            'Your email address has not been verified. Please check your inbox '
            'for the verification link or request a new one.',
          );
        }
        if (account == null || request.json['password'] != password) {
          return FakeResponse.error(401, 'Invalid email or password.');
        }
        return FakeResponse.ok({
          'userId': 'user-$email',
          'fullName': account.$2,
          'email': email,
          'roles': [account.$1],
          'token': 'token-$email',
          'expiresAt': DateTime.now()
              .toUtc()
              .add(const Duration(hours: 2))
              .toIso8601String(),
        });
      })
      ..on(
        'GET',
        '/api/PatientProfile/GetMyProfile',
        (_) => hasProfile
            ? FakeResponse.ok(profile())
            : FakeResponse.error(
                404,
                'Patient profile not found. Please create a profile first.',
              ),
      )
      ..on('GET', '/api/account/me', (request) {
        final email = request.bearer?.replaceFirst('token-', '') ?? '';
        final account = _roles[email];
        if (account == null) return const FakeResponse(401);
        return FakeResponse.ok({
          'userId': 'user-$email',
          'firstName': account.$2.split(' ').first,
          'lastName': account.$2.split(' ').skip(1).join(' '),
          'fullName': account.$2,
          'email': email,
          'emailConfirmed': true,
          'roles': [account.$1],
        });
      })
      ..on(
        'GET',
        '/api/prescriptions/my',
        (_) => FakeResponse.ok({
          'pageNumber': 1,
          'pageSize': 100,
          'results': [prescription()],
        }),
      )
      ..on(
        'GET',
        '/api/prescriptions/created-by-me',
        (_) => FakeResponse.ok({
          'pageNumber': 1,
          'pageSize': 100,
          'results': [prescription()],
        }),
      )
      ..on(
        'GET',
        '/api/prescriptions/:id',
        (request) =>
            FakeResponse.ok(prescription(id: int.parse(request.params['id']!))),
      )
      ..on(
        'GET',
        '/api/prescriptions/:id/dispensings',
        (_) => const FakeResponse.ok([]),
      )
      ..on(
        'GET',
        '/api/prescriptions/:id/safety-analysis',
        (_) => FakeResponse.ok(safety()),
      )
      ..on(
        'GET',
        '/api/doctor-patient-relationships/my-patients',
        (_) => FakeResponse.ok([link()]),
      )
      ..on(
        'GET',
        '/api/doctor-patient-relationships/my-doctors',
        (_) => FakeResponse.ok([link()]),
      )
      ..on(
        'GET',
        '/api/doctor-patient-relationships/incoming',
        (_) => FakeResponse.ok([
          link(id: 10, status: 'Pending', requestedBy: 'Patient'),
        ]),
      )
      ..on(
        'GET',
        '/api/doctor-patient-relationships/outgoing',
        (_) => const FakeResponse.ok([]),
      )
      ..on(
        'GET',
        '/api/admin/pharmacists/pending',
        (_) => FakeResponse.ok([
          {
            'id': 4,
            'userId': 'user-new-pharmacist',
            'fullName': 'Hany Saleh',
            'email': 'hany@example.com',
            'licenseNumber': 'EMS-80455',
            'bio': null,
            'createdAt': '2026-11-28T08:00:00',
          },
        ]),
      )
;
  }

  /// Signs in through the app's own repository.
  static Future<void> signIn(String email, {bool rememberMe = true}) async {
    final result = await getIt<AuthRepo>().login(
      email: email,
      password: password,
      rememberMe: rememberMe,
    );
    if (result.isLeft()) throw StateError('Sign in failed: $result');
  }
}
