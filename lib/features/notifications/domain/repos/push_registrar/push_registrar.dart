import 'package:roshita/features/notifications/domain/entities/push_message.dart';

/// Lets the server push notifications to this device, and tells the app when
/// one arrives. The inbox works without it.
abstract class PushRegistrar {
  /// Asks the person to allow notifications, then tells the server the
  /// address of this device. Keeps it up to date when the phone changes it.
  /// Without permission, or a server that takes no devices, nothing happens.
  Future<void> register();

  /// Tells the server to stop pushing to this device. Never fails: signing out
  /// must always work.
  Future<void> unregister();

  /// The address of this device, if it has one. Sent when logging out.
  Future<String?> currentToken();

  /// Pushes that arrive while the app is on screen.
  Stream<PushMessage> get received;

  /// Pushes the person tapped while the app was in the background.
  Stream<PushMessage> get opened;

  /// The push whose tap started the app, if one did.
  Future<PushMessage?> initialMessage();
}
