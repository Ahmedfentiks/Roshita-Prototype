import 'package:roshita/core/utils/network/api_client.dart';
import 'package:roshita/core/utils/network/api_exception.dart';
import 'package:roshita/core/utils/network/json_utils.dart';
import 'package:roshita/features/patient_profile/domain/entities/medical_profile.dart';

/// The profile as the server has it, with its ID.
typedef SavedProfile = ({String id, MedicalProfile profile});

/// The patient profile, condition and allergy endpoints of the Roshita API.
class PatientProfileRemote {
  const PatientProfileRemote({required this.apiClient});

  static const searchPageSize = 20;

  final ApiClient apiClient;

  /// Null before the patient has created one.
  Future<SavedProfile?> fetchProfile() async {
    try {
      final json = Json.map(
        await apiClient.get('/api/PatientProfile/GetMyProfile'),
      );
      return (id: Json.id(json['patientId']), profile: _profile(json));
    } on ApiException catch (error) {
      if (error.kind == ApiErrorKind.notFound) return null;
      rethrow;
    }
  }

  Future<String> saveBasics(
    MedicalProfile profile, {
    required bool create,
  }) async {
    final body = {
      'dateOfBirth': Json.formatDate(profile.dateOfBirth!),
      'biologicalSex': switch (profile.gender) {
        Gender.male => 'Male',
        Gender.female => 'Female',
        null => null,
      },
      'isPregnant': profile.gender == Gender.female
          ? profile.isPregnant
          : false,
    };
    final json = Json.map(
      create
          ? await apiClient.post(
              '/api/PatientProfile/CreateProfile',
              body: body,
            )
          : await apiClient.put(
              '/api/PatientProfile/UpdateProfile',
              body: body,
            ),
    );
    return Json.id(json['patientId']);
  }

  Future<void> addCondition(ProfileCondition condition) => condition.isCustom
      ? apiClient.post(
          '/api/PatientConditions/AddCustomCondition',
          body: {'customName': condition.name.trim()},
        )
      : apiClient.post(
          '/api/PatientConditions/AddCatalogCondition',
          body: {'medicalConditionId': int.tryParse(condition.catalogId!)},
        );

  Future<void> removeCondition(String id) =>
      apiClient.delete('/api/PatientConditions/RemoveCondition/$id');

  Future<void> addAllergy(ProfileAllergy allergy) => apiClient.post(
    '/api/patient-allergies',
    body: allergy.catalogId == null
        ? {
            'allergyName': allergy.name.trim(),
            'allergyType': 'Unspecified',
            'severity': 'Unknown',
          }
        : {
            'allergenId': int.tryParse(allergy.catalogId!),
            'allergyName': '',
            'severity': 'Unknown',
          },
  );

  Future<void> removeAllergy(String id) =>
      apiClient.delete('/api/patient-allergies/$id');

  Future<List<CatalogEntry>> searchConditions(String query) async {
    final json = Json.map(
      await apiClient.get(
        '/api/medical-conditions/search',
        auth: false,
        query: {'q': query, 'pageNumber': 1, 'pageSize': searchPageSize},
      ),
    );
    return [
      for (final item in Json.list(json['results']))
        CatalogEntry(
          id: Json.id(item['id']),
          name: item['nameEn'] as String? ?? '',
          nameAr: item['nameAr'] as String?,
          category: item['category'] as String?,
        ),
    ];
  }

  Future<List<CatalogEntry>> searchAllergens(String query) async {
    final json = Json.map(
      await apiClient.get(
        '/api/allergies/search',
        auth: false,
        query: {'q': query, 'pageNumber': 1, 'pageSize': searchPageSize},
      ),
    );
    return [
      for (final item in Json.list(json['results']))
        CatalogEntry(
          id: Json.id(item['id']),
          name: item['nameEn'] as String? ?? '',
          nameAr: item['nameAr'] as String?,
          category: item['category'] as String?,
        ),
    ];
  }

  static MedicalProfile _profile(Map<String, dynamic> json) {
    final sex = '${json['biologicalSex'] ?? ''}'.trim().toLowerCase();
    return MedicalProfile(
      dateOfBirth: Json.dateOrNull(json['dateOfBirth']),
      gender: sex.startsWith('f')
          ? Gender.female
          : sex.startsWith('m')
          ? Gender.male
          : null,
      isPregnant: json['isPregnant'] as bool?,
      conditions: [
        for (final item in Json.list(json['conditions']))
          ProfileCondition(
            id: Json.id(item['id']),
            catalogId: item['medicalConditionId'] == null
                ? null
                : Json.id(item['medicalConditionId']),
            name:
                item['conditionName'] as String? ??
                item['customName'] as String? ??
                '',
          ),
      ],
      allergies: [
        for (final item in Json.list(json['allergies']))
          ProfileAllergy(
            id: Json.id(item['id']),
            catalogId: item['allergenId'] == null
                ? null
                : Json.id(item['allergenId']),
            name: item['allergyName'] as String? ?? '',
          ),
      ],
    );
  }
}
