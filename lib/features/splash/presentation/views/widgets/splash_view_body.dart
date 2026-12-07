import 'package:flutter/material.dart';
import 'package:roshita/features/splash/presentation/views/widgets/splash_artwork.dart';
import 'package:roshita/features/splash/presentation/views/widgets/splash_background.dart';

/// The animated artwork of [SplashView].
class SplashViewBody extends StatelessWidget {
  const SplashViewBody({super.key, required this.onCompleted});

  final VoidCallback onCompleted;

  @override
  Widget build(BuildContext context) {
    return SplashBackground(
      child: LayoutBuilder(
        builder: (context, constraints) => SplashArtwork(
          viewport: constraints.biggest,
          onCompleted: onCompleted,
        ),
      ),
    );
  }
}
