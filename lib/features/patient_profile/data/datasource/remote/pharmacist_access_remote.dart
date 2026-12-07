import 'package:roshita/core/utils/network/api_client.dart';
import 'package:roshita/core/utils/network/json_utils.dart';
import 'package:roshita/features/patient_profile/domain/entities/pharmacist_access.dart';

/// The patient endpoints of API reference sections 13.1 and 13.4.
class PharmacistAccessRemote {
  const PharmacistAccessRemote({required this.apiClient});

  static const _base = '/api/patients/me';

  final ApiClient apiClient;

  Future<String> fetchPharmacyCode() async {
    final json = Json.map(await apiClient.get('/api/users/me/qr'));
    // Used exactly as returned. Without it there is no code to show.
    return json['qrPayload']! as String;
  }

  Future<PharmacistAccessList> fetchAccess() async {
    final requests = Json.list(await apiClient.get('$_base/access-requests'));
    final authorized = Json.list(
      await apiClient.get('$_base/authorized-pharmacists'),
    );
    return PharmacistAccessList(
      requests: [
        for (final json in requests)
          PharmacistRequest(
            requestId: Json.id(json['requestId']),
            pharmacistName: json['pharmacistName'] as String? ?? '',
            requestedAt: Json.utc(json['requestedAt']),
          ),
      ],
      authorized: [
        for (final json in authorized)
          AuthorizedPharmacist(
            pharmacistId: Json.id(json['pharmacistId']),
            pharmacistName: json['pharmacistName'] as String? ?? '',
            approvedAt: Json.utc(json['approvedAt']),
          ),
      ],
    );
  }

  Future<void> respond(String requestId, {required bool accept}) =>
      apiClient.post(
        '$_base/access-requests/${Uri.encodeComponent(requestId)}/respond',
        body: {'decision': accept ? 'Accept' : 'Reject'},
      );

  Future<void> revoke(String pharmacistId) => apiClient.delete(
    '$_base/authorized-pharmacists/${Uri.encodeComponent(pharmacistId)}',
  );
}
