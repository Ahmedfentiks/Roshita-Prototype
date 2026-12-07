// The server pushes to FCM registration tokens, which `getToken` and
// `onTokenRefresh` give. Their replacement gives a Firebase Installation ID,
// which the server does not take.
// ignore_for_file: deprecated_member_use
import 'dart:async';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform;
import 'package:roshita/features/notifications/data/datasource/remote/notifications_remote.dart';
import 'package:roshita/features/notifications/domain/entities/push_message.dart';
import 'package:roshita/features/notifications/domain/repos/push_registrar/push_registrar.dart';

/// Pushes through Firebase Cloud Messaging. The token is never logged: it is
/// the address anyone could push to.
class FirebasePushRegistrar implements PushRegistrar {
  FirebasePushRegistrar({
    required this.notificationsRemote,
    FirebaseMessaging? messaging,
  }) : _given = messaging;

  final NotificationsRemote notificationsRemote;
  final FirebaseMessaging? _given;

  /// Not read until it is used, so that nothing needs Firebase before then.
  FirebaseMessaging get _messaging => _given ?? FirebaseMessaging.instance;

  String? _current;
  StreamSubscription<String>? _rotation;

  static String get _platform =>
      defaultTargetPlatform == TargetPlatform.iOS ? 'Ios' : 'Android';

  @override
  Future<void> register() async {
    try {
      final settings = await _messaging.requestPermission();
      if (settings.authorizationStatus == AuthorizationStatus.denied) return;
      final token = await _messaging.getToken();
      if (token == null) return;
      await _send(token);
      // Firebase changes the token now and then.
      _rotation ??= _messaging.onTokenRefresh.listen(
        (fresh) => unawaited(_send(fresh, previous: _current)),
      );
    } on Object {
      // The inbox still works; the next sign in tries again.
    }
  }

  Future<void> _send(String token, {String? previous}) async {
    try {
      await notificationsRemote.registerDevice(
        token: token,
        platform: _platform,
        previousToken: previous,
      );
      _current = token;
    } on Object {
      // Not registered this time.
    }
  }

  @override
  Future<void> unregister() async {
    try {
      final token = _current ?? await _messaging.getToken();
      if (token != null) await notificationsRemote.unregisterDevice(token);
    } on Object {
      // Signing out goes on.
    }
    await _rotation?.cancel();
    _rotation = null;
    _current = null;
  }

  @override
  Future<String?> currentToken() async {
    try {
      return _current ?? await _messaging.getToken();
    } on Object {
      return null;
    }
  }

  @override
  Stream<PushMessage> get received => FirebaseMessaging.onMessage.map(_message);

  @override
  Stream<PushMessage> get opened =>
      FirebaseMessaging.onMessageOpenedApp.map(_message);

  @override
  Future<PushMessage?> initialMessage() async {
    try {
      final message = await _messaging.getInitialMessage();
      return message == null ? null : _message(message);
    } on Object {
      return null;
    }
  }

  static PushMessage _message(RemoteMessage message) => PushMessage(
    notificationId: message.data['notificationId'] as String?,
    title: message.notification?.title ?? '',
    body: message.notification?.body ?? '',
  );
}
