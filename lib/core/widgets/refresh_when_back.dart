import 'package:flutter/widgets.dart';
import 'package:roshita/core/widgets/refresh_on_return.dart';

/// Calls [onRefresh] when the page at [path] is on top again, and when the app
/// is brought back to the front. Both can leave what a page shows out of date:
/// a screen above it changed the data, or time passed while the app was away.
class RefreshWhenBack extends StatefulWidget {
  const RefreshWhenBack({
    super.key,
    required this.path,
    required this.onRefresh,
    required this.child,
  });

  final String path;
  final VoidCallback onRefresh;
  final Widget child;

  @override
  State<RefreshWhenBack> createState() => _RefreshWhenBackState();
}

class _RefreshWhenBackState extends State<RefreshWhenBack> {
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(onResume: () => widget.onRefresh());
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => RefreshOnReturn(
    path: widget.path,
    onReturn: widget.onRefresh,
    child: widget.child,
  );
}
