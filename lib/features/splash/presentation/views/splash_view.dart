import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:roshita/features/splash/presentation/views/widgets/splash_view_body.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key, required this.onCompleted});

  /// Called once the animation has finished; the router picks the next screen.
  final VoidCallback onCompleted;

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final icons = brightness == Brightness.dark
        ? Brightness.light
        : Brightness.dark;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: icons,
        statusBarBrightness: brightness,
        systemNavigationBarColor: Colors.transparent,
        systemNavigationBarIconBrightness: icons,
        systemNavigationBarContrastEnforced: false,
      ),
      child: Scaffold(body: SplashViewBody(onCompleted: onCompleted)),
    );
  }
}
