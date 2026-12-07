import 'dart:async';

import 'package:roshita/features/notifications/domain/entities/push_message.dart';
import 'package:roshita/features/notifications/domain/repos/push_registrar/push_registrar.dart';

/// Records what the app asks of Firebase, and lets a test deliver pushes.
class FakePushRegistrar implements PushRegistrar {
  var registered = 0;
  var unregistered = 0;

  /// The address of the fake device.
  String? token = 'device-token';

  PushMessage? launchedBy;

  final _received = StreamController<PushMessage>.broadcast();
  final _opened = StreamController<PushMessage>.broadcast();

  /// A push that arrives while the app is on screen.
  void receive(PushMessage message) => _received.add(message);

  /// A push the person taps while the app is in the background.
  void open(PushMessage message) => _opened.add(message);

  @override
  Future<void> register() async => registered++;

  @override
  Future<void> unregister() async => unregistered++;

  @override
  Future<String?> currentToken() async => token;

  @override
  Stream<PushMessage> get received => _received.stream;

  @override
  Stream<PushMessage> get opened => _opened.stream;

  @override
  Future<PushMessage?> initialMessage() async => launchedBy;
}
