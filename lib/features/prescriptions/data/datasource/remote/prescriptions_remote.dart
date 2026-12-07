import 'package:roshita/core/utils/network/api_client.dart';
import 'package:roshita/core/utils/network/api_config.dart';
import 'package:roshita/core/utils/network/json_utils.dart';
import 'package:roshita/features/prescriptions/data/models/prescription_model.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription_draft.dart';

/// The prescription endpoints of the Roshita API.
class PrescriptionsRemote {
  const PrescriptionsRemote({required this.apiClient});

  final ApiClient apiClient;

  /// Lists have no total, so pages are read until a short one comes back. The
  /// app stops after this many, which is far more than anyone has.
  static const _maxPages = 10;

  Future<List<Prescription>> fetchMine() => _all('/api/prescriptions/my');

  Future<List<Prescription>> fetchCreatedByMe() =>
      _all('/api/prescriptions/created-by-me');

  Future<List<Prescription>> fetchForPatient(String patientProfileId) =>
      _all('/api/prescriptions/patient/$patientProfileId');

  Future<Prescription> fetch(String id) async => PrescriptionModel.fromJson(
    Json.map(await apiClient.get('/api/prescriptions/$id')),
  );

  Future<Prescription> record(PharmacistPrescriptionDraft draft) async =>
      PrescriptionModel.fromJson(
        Json.map(
          await apiClient.post(
            '/api/prescriptions/pharmacist',
            body: PrescriptionModel.pharmacistDraftToJson(draft),
          ),
        ),
      );

  Future<Prescription> open(String accessCode) async =>
      PrescriptionModel.fromJson(
        Json.map(
          await apiClient.post(
            '/api/prescriptions/open',
            body: {'accessCode': accessCode},
          ),
        ),
      );

  Future<Prescription> cancel(String id, String reason) async =>
      PrescriptionModel.fromJson(
        Json.map(
          await apiClient.put(
            '/api/prescriptions/$id/cancel',
            body: {'reason': reason},
          ),
        ),
      );

  Future<DispensingRecord> dispense(
    String id,
    List<DispenseLine> lines, {
    String notes = '',
  }) async => PrescriptionModel.dispensingFromJson(
    Json.map(
      await apiClient.post(
        '/api/prescriptions/$id/dispensings',
        body: {
          'notes': notes.trim().isEmpty ? null : notes.trim(),
          'items': [
            for (final line in lines)
              {
                'prescriptionItemId': int.tryParse(line.itemId),
                'quantity': line.quantity,
                'alternativeSuggestionId': line.alternativeSuggestionId == null
                    ? null
                    : int.tryParse(line.alternativeSuggestionId!),
              },
          ],
        },
      ),
    ),
  );

  Future<List<DispensingRecord>> fetchDispensings(String id) async => [
    for (final record in Json.list(
      await apiClient.get('/api/prescriptions/$id/dispensings'),
    ))
      PrescriptionModel.dispensingFromJson(record),
  ];

  Future<List<Prescription>> _all(String path) async {
    const pageSize = ApiConfig.maxPageSize;
    final all = <Prescription>[];
    for (var page = 1; page <= _maxPages; page++) {
      final json = Json.map(
        await apiClient.get(
          path,
          query: {'pageNumber': page, 'pageSize': pageSize},
        ),
      );
      final results = Json.list(json['results']);
      all.addAll(results.map(PrescriptionModel.fromJson));
      if (results.length < pageSize) break;
    }
    return all..sort((a, b) => b.issuedOn.compareTo(a.issuedOn));
  }
}
