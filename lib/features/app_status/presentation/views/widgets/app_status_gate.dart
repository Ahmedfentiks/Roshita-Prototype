import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/features/app_status/presentation/manager/app_status/app_status_cubit.dart';
import 'package:roshita/features/app_status/presentation/views/service_closed_view.dart';
import 'package:roshita/features/authentication/presentation/manager/session/session_cubit.dart';

/// Puts [ServiceClosedView] over the app while it may not be used. The app
/// stays as it was underneath, ready for when the server serves it again. It
/// asks again each time the person comes back to the app.
class AppStatusGate extends StatefulWidget {
  const AppStatusGate({super.key, required this.child});

  final Widget child;

  @override
  State<AppStatusGate> createState() => _AppStatusGateState();
}

class _AppStatusGateState extends State<AppStatusGate> {
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(
      onResume: context.read<AppStatusCubit>().check,
    );
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppStatusCubit>().state;
    final user = context.watch<SessionCubit>().state.user;
    final status = state.status;
    final cubit = context.read<AppStatusCubit>();
    // The server lets administrators work through maintenance.
    final maintenance =
        status.isUnderMaintenance &&
        !(user?.isAdmin ?? false) &&
        !state.isSigningIn;
    return Stack(
      children: [
        widget.child,
        if (status.updateRequired || maintenance)
          Positioned.fill(
            child: ServiceClosedView(
              status: status,
              isChecking: state.isChecking,
              onRetry: cubit.check,
              onSignIn: !status.updateRequired && user == null
                  ? cubit.allowSignIn
                  : null,
            ),
          ),
      ],
    );
  }
}
