import 'package:equatable/equatable.dart';

/// Whether the server serves this app, and what to tell the person if not.
class AppStatus extends Equatable {
  const AppStatus({
    this.isUnderMaintenance = false,
    this.maintenanceMessage = '',
    this.updateRequired = false,
    this.latestVersion = '',
    this.storeUrl = '',
  });

  final bool isUnderMaintenance;

  /// The administrator's own words, when they wrote any.
  final String maintenanceMessage;
  final bool updateRequired;
  final String latestVersion;

  /// Where the newer app is, for this kind of phone. Empty when not given.
  final String storeUrl;

  @override
  List<Object?> get props => [
    isUnderMaintenance,
    maintenanceMessage,
    updateRequired,
    latestVersion,
    storeUrl,
  ];
}
