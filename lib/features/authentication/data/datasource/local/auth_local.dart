import 'package:roshita/core/utils/storage/key_value_store.dart';
import 'package:roshita/features/authentication/data/models/app_user_model.dart';

/// Persists the remembered session. Passwords are never stored.
class AuthLocal {
  const AuthLocal({required this.keyValueStore});

  static const _sessionKey = 'auth.session';

  final KeyValueStore keyValueStore;

  /// An administrator is never restored: that role may not come from what is
  /// stored on the device.
  AppUserModel? readSession() {
    final json = keyValueStore.read(_sessionKey);
    if (json is! Map) return null;
    final user = AppUserModel.fromJson(json);
    return user.isAdmin ? null : user;
  }

  Future<void> saveSession(AppUserModel user) =>
      keyValueStore.write(_sessionKey, user.toJson());

  Future<void> clearSession() => keyValueStore.delete(_sessionKey);
}
