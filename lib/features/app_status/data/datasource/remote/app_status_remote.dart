import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform;
import 'package:roshita/core/utils/network/api_client.dart';
import 'package:roshita/core/utils/network/json_utils.dart';
import 'package:roshita/features/app_status/domain/entities/app_status.dart';

/// The public configuration of guides/Admin-Settings-and-Notifications.md.
class AppStatusRemote {
  const AppStatusRemote({required this.apiClient});

  final ApiClient apiClient;

  Future<AppStatus> fetch() async {
    final json = Json.map(await apiClient.get('/api/app/config', auth: false));
    final links = json['links'] is Map ? Json.map(json['links']) : const {};
    final store = defaultTargetPlatform == TargetPlatform.iOS
        ? links['iosStoreUrl']
        : links['androidStoreUrl'];
    return AppStatus(
      isUnderMaintenance: json['maintenanceMode'] as bool? ?? false,
      maintenanceMessage: json['maintenanceMessage'] as String? ?? '',
      updateRequired: json['updateRequired'] as bool? ?? false,
      latestVersion: json['latestVersion'] as String? ?? '',
      storeUrl: store as String? ?? '',
    );
  }
}
