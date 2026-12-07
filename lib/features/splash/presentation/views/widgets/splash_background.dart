import 'package:flutter/material.dart';
import 'package:roshita/features/splash/presentation/views/widgets/light_background.dart';
import 'package:roshita/features/splash/presentation/views/widgets/dark_background.dart';

class SplashBackground extends StatelessWidget {
  const SplashBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final content = SafeArea(child: ClipRect(child: child));

    return Theme.of(context).brightness == Brightness.dark
        ? DarkBackground(child: content)
        : LightBackground(child: content);
  }
}
