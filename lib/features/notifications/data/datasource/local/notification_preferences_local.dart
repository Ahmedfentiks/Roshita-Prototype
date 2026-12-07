import 'package:roshita/core/utils/storage/key_value_store.dart';
import 'package:roshita/features/notifications/domain/entities/notification_preferences.dart';

class NotificationPreferencesLocal {
  const NotificationPreferencesLocal({required this.keyValueStore});

  static const _key = 'notifications.preferences';

  final KeyValueStore keyValueStore;

  NotificationPreferences read() {
    final json = keyValueStore.read(_key);
    if (json is! Map) return const NotificationPreferences();
    return NotificationPreferences(
      enabled: json['enabled'] as bool,
      medicationReminders: json['medicationReminders'] as bool,
      prescriptionUpdates: json['prescriptionUpdates'] as bool,
      appUpdates: json['appUpdates'] as bool,
    );
  }

  Future<void> save(NotificationPreferences preferences) =>
      keyValueStore.write(_key, {
        'enabled': preferences.enabled,
        'medicationReminders': preferences.medicationReminders,
        'prescriptionUpdates': preferences.prescriptionUpdates,
        'appUpdates': preferences.appUpdates,
      });
}
