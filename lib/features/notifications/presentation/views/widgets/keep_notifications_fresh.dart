import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/manager/load/load_cubit.dart';
import 'package:roshita/core/widgets/refresh_when_back.dart';
import 'package:roshita/features/notifications/domain/entities/notification_feed.dart';

/// A home reads the inbox again whenever its dot may be out of date: on coming
/// back to the home at [homePath], on coming back to the app, and when a push
/// arrives on [pushes].
class KeepNotificationsFresh extends StatefulWidget {
  const KeepNotificationsFresh({
    super.key,
    required this.homePath,
    required this.child,
    this.pushes,
  });

  final String homePath;
  final Widget child;

  /// Fires whenever the server pushes a notification while the app is open.
  final Stream<void>? pushes;

  @override
  State<KeepNotificationsFresh> createState() => _KeepNotificationsFreshState();
}

class _KeepNotificationsFreshState extends State<KeepNotificationsFresh> {
  StreamSubscription<void>? _pushes;

  @override
  void initState() {
    super.initState();
    _pushes = widget.pushes?.listen((_) => _load());
  }

  void _load() {
    if (mounted) context.read<LoadCubit<NotificationFeed>>().load();
  }

  @override
  void dispose() {
    _pushes?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => RefreshWhenBack(
    path: widget.homePath,
    onRefresh: _load,
    child: widget.child,
  );
}
