import 'dart:async';

import 'package:flutter/widgets.dart';

/// Keeps what a page shows of the pharmacist's access requests current. The
/// patient answers on their own phone, so the page reads the requests again
/// on its own: when it opens, every [interval], when the app comes back to the
/// front, and when a push arrives on [pushes].
class AccessRequestsWatcher extends StatefulWidget {
  const AccessRequestsWatcher({
    super.key,
    required this.refresh,
    required this.child,
    this.pushes,
    this.interval = const Duration(seconds: 15),
  });

  /// Reads the waiting requests again and rebuilds what shows them.
  final Future<void> Function() refresh;
  final Widget child;
  final Stream<void>? pushes;
  final Duration interval;

  @override
  State<AccessRequestsWatcher> createState() => _AccessRequestsWatcherState();
}

class _AccessRequestsWatcherState extends State<AccessRequestsWatcher> {
  Timer? _timer;
  StreamSubscription<void>? _pushes;
  late final AppLifecycleListener _lifecycle;
  var _reading = false;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(widget.interval, (_) => _read());
    _pushes = widget.pushes?.listen((_) => _read());
    _lifecycle = AppLifecycleListener(onResume: _read);
    _read();
  }

  Future<void> _read() async {
    if (_reading) return;
    _reading = true;
    try {
      await widget.refresh();
    } finally {
      _reading = false;
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pushes?.cancel();
    _lifecycle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
