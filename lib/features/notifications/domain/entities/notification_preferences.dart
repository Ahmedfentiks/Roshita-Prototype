import 'package:equatable/equatable.dart';

class NotificationPreferences extends Equatable {
  const NotificationPreferences({
    this.enabled = true,
    this.medicationReminders = true,
    this.prescriptionUpdates = true,
    this.appUpdates = false,
  });

  /// Master switch; the types below only apply while this is on.
  final bool enabled;
  final bool medicationReminders;
  final bool prescriptionUpdates;
  final bool appUpdates;

  NotificationPreferences copyWith({
    bool? enabled,
    bool? medicationReminders,
    bool? prescriptionUpdates,
    bool? appUpdates,
  }) {
    return NotificationPreferences(
      enabled: enabled ?? this.enabled,
      medicationReminders: medicationReminders ?? this.medicationReminders,
      prescriptionUpdates: prescriptionUpdates ?? this.prescriptionUpdates,
      appUpdates: appUpdates ?? this.appUpdates,
    );
  }

  @override
  List<Object?> get props => [
    enabled,
    medicationReminders,
    prescriptionUpdates,
    appUpdates,
  ];
}
