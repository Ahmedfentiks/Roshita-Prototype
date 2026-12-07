import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

/// Calls [onReturn] when the screen at [path] is on top again. Screens opened
/// above a dashboard change its data, so it has to read everything again.
class RefreshOnReturn extends StatefulWidget {
  const RefreshOnReturn({
    super.key,
    required this.path,
    required this.onReturn,
    required this.child,
  });

  final String path;
  final VoidCallback onReturn;
  final Widget child;

  @override
  State<RefreshOnReturn> createState() => _RefreshOnReturnState();
}

class _RefreshOnReturnState extends State<RefreshOnReturn> {
  GoRouter? _router;
  bool _isOnTop = true;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_router != null) return;
    _router = GoRouter.of(context);
    _router!.routerDelegate.addListener(_onRouteChanged);
  }

  @override
  void dispose() {
    _router?.routerDelegate.removeListener(_onRouteChanged);
    super.dispose();
  }

  void _onRouteChanged() {
    final matches = _router!.routerDelegate.currentConfiguration;
    if (matches.isEmpty) return;
    final isOnTop = matches.last.matchedLocation == widget.path;
    if (isOnTop && !_isOnTop && mounted) widget.onReturn();
    _isOnTop = isOnTop;
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
