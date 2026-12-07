import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/service_locator.dart';
import 'package:roshita/features/authentication/domain/repos/auth_repo.dart';
import 'package:roshita/features/notifications/domain/entities/push_message.dart';
import 'package:roshita/features/notifications/domain/repos/inbox_repo/inbox_repo.dart';
import 'package:roshita/features/notifications/domain/repos/notice_shower/notice_shower.dart';
import 'package:roshita/features/notifications/domain/repos/push_registrar/push_registrar.dart';
import 'package:roshita/features/notifications/presentation/views/widgets/notification_text.dart';

/// Puts the server's notifications on the phone while the app is open.
///
/// A push is shown as it arrives. The inbox is also read now and then: after a
/// time without a connection, what arrived meanwhile is announced as soon as
/// the server can be reached again. Reading it when the app has just opened
/// announces nothing, as the system has shown what was pushed while it was
/// closed.
class AnnounceNotifications extends StatefulWidget {
  const AnnounceNotifications({super.key, required this.child});

  /// How soon after opening the inbox is first read.
  static const firstCheck = Duration(seconds: 3);

  /// How often it is read while the app is open.
  static const every = Duration(seconds: 30);

  /// The most put up at once, after a long time away.
  static const atMost = 5;

  final Widget child;

  @override
  State<AnnounceNotifications> createState() => _AnnounceNotificationsState();
}

class _AnnounceNotificationsState extends State<AnnounceNotifications> {
  late final StreamSubscription<PushMessage> _pushes;
  late final AppLifecycleListener _lifecycle;
  Timer? _timer;

  /// Whether the next reading only notes what is there, without announcing it.
  var _justOpened = true;
  var _isChecking = false;

  @override
  void initState() {
    super.initState();
    _pushes = getIt<PushRegistrar>().received.listen(_showPush);
    _lifecycle = AppLifecycleListener(
      onResume: () {
        _justOpened = true;
        _schedule(AnnounceNotifications.firstCheck);
      },
      onPause: () => _timer?.cancel(),
    );
    _schedule(AnnounceNotifications.firstCheck);
  }

  void _schedule(Duration wait) {
    _timer?.cancel();
    _timer = Timer(wait, () async {
      await _check();
      if (mounted) _schedule(AnnounceNotifications.every);
    });
  }

  bool get _isForAUser {
    final user = getIt<AuthRepo>().currentUser;
    return user != null && !user.isAdmin;
  }

  Future<void> _showPush(PushMessage message) async {
    if (!_isForAUser || !mounted) return;
    final id = message.notificationId ?? '';
    final fallback = context.l10n.newNotificationPush;
    await getIt<NoticeShower>().show(
      id: id,
      title: message.title.isEmpty ? context.l10n.appName : message.title,
      body: message.body.isEmpty ? fallback : message.body,
    );
    if (id.isNotEmpty) await getIt<InboxRepo>().markAnnounced(id);
  }

  Future<void> _check() async {
    if (!_isForAUser || _isChecking) return;
    _isChecking = true;
    final found = await getIt<InboxRepo>().takeUnannounced();
    _isChecking = false;
    if (!mounted) return;
    found.fold(
      // Unreachable: whatever is there when it can be read again was missed.
      (_) => _justOpened = false,
      (missed) {
        if (_justOpened) {
          _justOpened = false;
          return;
        }
        final l10n = context.l10n;
        final first = missed.length > AnnounceNotifications.atMost
            ? missed.length - AnnounceNotifications.atMost
            : 0;
        for (final item in missed.skip(first)) {
          final text = describeNotification(l10n, item);
          unawaited(
            getIt<NoticeShower>().show(
              id: item.id.split(':').last,
              title: text.title,
              body: text.body,
            ),
          );
        }
      },
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pushes.cancel();
    _lifecycle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
