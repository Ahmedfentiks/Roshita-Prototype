import 'package:roshita/core/utils/network/api_client.dart';
import 'package:roshita/core/utils/network/api_config.dart';
import 'package:roshita/core/utils/network/json_utils.dart';
import 'package:roshita/features/pharmacist/domain/entities/pharmacy_activity.dart';
import 'package:roshita/features/pharmacist/domain/entities/pharmacy_patient.dart';
import 'package:roshita/features/prescriptions/data/models/prescription_model.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription.dart';

/// The pharmacist endpoints of API reference sections 11.9 and 13.
class PharmacistRemote {
  const PharmacistRemote({required this.apiClient});

  /// Enough for a list on a phone without asking forever.
  static const _maxPages = 5;

  final ApiClient apiClient;

  static String _patient(String id) =>
      '/api/pharmacists/patients/${Uri.encodeComponent(id)}';

  Future<DailyDashboard> fetchDashboard() async {
    final json = Json.map(await apiClient.get('/api/pharmacists/me/dashboard'));
    int count(String key) => (json[key] as num?)?.toInt() ?? 0;
    return DailyDashboard(
      prescriptionsCreated: count('prescriptionsCreated'),
      uniqueRegisteredPatients: count('uniqueRegisteredPatients'),
    );
  }

  Future<FoundPatient> findById(String patientId) async =>
      _found(await apiClient.get(_patient(patientId)));

  Future<FoundPatient> findByQr(String payload) async => _found(
    await apiClient.post(
      '/api/pharmacists/patients/resolve-qr',
      body: {'qrPayload': payload},
    ),
  );

  Future<DateTime> requestAccess(String patientId) async {
    final json = Json.map(
      await apiClient.post('${_patient(patientId)}/access-requests'),
    );
    return Json.utcOrNull(json['requestedAt']) ?? DateTime.now().toUtc();
  }

  Future<List<ApprovedPatient>> fetchApprovedPatients({
    String search = '',
  }) async => [
    for (final json in await _pages(
      '/api/pharmacists/me/patients',
      query: {if (search.isNotEmpty) 'search': search},
    ))
      ApprovedPatient(
        patientId: Json.id(json['patientId']),
        fullName: json['fullName'] as String? ?? '',
        approvedAt: Json.utc(json['approvedAt']),
        prescriptionCount: (json['prescriptionCount'] as num?)?.toInt() ?? 0,
        lastPrescriptionAt: Json.utcOrNull(json['lastPrescriptionAt']),
      ),
  ];

  Future<SharedMedicalProfile> fetchProfile(String patientId) async {
    final json = Json.map(
      await apiClient.get('${_patient(patientId)}/profile'),
    );
    // A missing profile is an error, never an empty record: "no allergies"
    // may only be said when the server said it.
    final profile = Json.map(json['profile']);
    return SharedMedicalProfile(
      patientId: Json.id(json['patientId']),
      fullName: json['fullName'] as String? ?? '',
      approvedAt: Json.utc(json['approvedAt']),
      dateOfBirth: Json.dateOrNull(profile['dateOfBirth']),
      age: (profile['age'] as num?)?.toInt(),
      biologicalSex: profile['biologicalSex'] as String?,
      isPregnant: profile['isPregnant'] as bool?,
      allergies: [
        for (final allergy in Json.list(profile['allergies']))
          RecordedAllergy(
            name: allergy['allergyName'] as String? ?? '',
            severity: allergy['severity'] == 'Unknown'
                ? null
                : allergy['severity'] as String?,
            reaction: allergy['reaction'] as String?,
          ),
      ],
      conditions: [
        for (final condition in Json.list(profile['conditions']))
          condition['conditionName'] as String? ??
              condition['customName'] as String? ??
              '',
      ],
    );
  }

  Future<List<Prescription>> fetchPatientPrescriptions(
    String patientId,
  ) async => [
    for (final json in await _pages('${_patient(patientId)}/prescriptions'))
      PrescriptionModel.fromJson(json),
  ];

  /// Reads pages until a short one. Not every list reports a total.
  Future<List<Map<String, dynamic>>> _pages(
    String path, {
    Map<String, dynamic> query = const {},
  }) async {
    final all = <Map<String, dynamic>>[];
    for (var page = 1; page <= _maxPages; page++) {
      final json = Json.map(
        await apiClient.get(
          path,
          query: {
            ...query,
            'pageNumber': page,
            'pageSize': ApiConfig.maxPageSize,
          },
        ),
      );
      final results = Json.list(json['results']);
      all.addAll(results);
      if (results.length < ApiConfig.maxPageSize) break;
    }
    return all;
  }

  static FoundPatient _found(Object? body) {
    final json = Json.map(body);
    return FoundPatient(
      patientId: Json.id(json['patientId']),
      fullName: json['fullName'] as String? ?? '',
      access: switch ('${json['relationshipStatus']}'.toLowerCase()) {
        'none' => PatientAccess.none,
        'pending' => PatientAccess.pending,
        'authorized' => PatientAccess.authorized,
        'rejected' => PatientAccess.rejected,
        'revoked' => PatientAccess.revoked,
        _ => PatientAccess.unknown,
      },
    );
  }
}
