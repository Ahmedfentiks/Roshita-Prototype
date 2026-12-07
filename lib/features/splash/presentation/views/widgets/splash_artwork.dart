import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';

import 'package:roshita/features/splash/presentation/views/widgets/splash_icon.dart';

class SplashArtwork extends StatefulWidget {
  const SplashArtwork({
    super.key,
    required this.viewport,
    required this.onCompleted,
  });

  final Size viewport;
  final VoidCallback onCompleted;

  @override
  State<SplashArtwork> createState() => _SplashArtworkState();
}

class _SplashArtworkState extends State<SplashArtwork>
    with SingleTickerProviderStateMixin {
  static const _durationMs = 3300;
  static const _lensArrival = 1815 / _durationMs;
  static const _lensSettled = 2200 / _durationMs;
  static const _copyVisible = 2440 / _durationMs;

  late final AnimationController _controller;
  late final Animation<double> _logoOpacity;
  late final Animation<double> _logoScale;
  late final Animation<double> _lensEntrance;
  late final Animation<double> _lensPlacement;
  late final Animation<double> _copyOpacity;
  Future<void>? _prepareAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: _durationMs),
      animationBehavior: AnimationBehavior.preserve,
    )..addStatusListener(_onAnimationStatus);

    _logoOpacity = _controller.drive(
      CurveTween(
        curve: const Interval(0, 578 / _durationMs, curve: Curves.easeOut),
      ),
    );
    _logoScale = _logoOpacity.drive(Tween<double>(begin: 0.94, end: 1));
    _lensEntrance = _controller.drive(
      CurveTween(
        curve: const Interval(
          688 / _durationMs,
          _lensArrival,
          curve: Curves.easeOutCubic,
        ),
      ),
    );
    _lensPlacement = _controller.drive(
      CurveTween(curve: const Interval(_lensArrival, _lensSettled)),
    );
    _copyOpacity = _controller.drive(
      CurveTween(
        curve: const Interval(
          _lensSettled,
          _copyVisible,
          curve: Curves.easeOut,
        ),
      ),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _prepareAnimation ??= _playAnimation();
  }

  Future<void> _playAnimation() async {
    await Future.wait<void>([
      precacheImage(SplashIcon.logoImage, context),
      precacheImage(SplashIcon.magnifierImage, context),
    ]);
    if (!mounted) return;

    final reducedMotion = MediaQuery.disableAnimationsOf(context);
    _controller.forward(from: reducedMotion ? _copyVisible : 0);
  }

  void _onAnimationStatus(AnimationStatus status) {
    if (status == AnimationStatus.completed) {
      widget.onCompleted();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final iconHeight = math.min(
      164.0,
      math.min(widget.viewport.width * 0.36, widget.viewport.height * 0.36),
    );

    return Align(
      alignment: const Alignment(0, 0.055),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            FadeTransition(
              opacity: _logoOpacity,
              child: SplashIcon(
                viewport: widget.viewport,
                height: iconHeight,
                logoScale: _logoScale,
                controller: _controller,
                entrance: _lensEntrance,
                placement: _lensPlacement,
              ),
            ),
            const SizedBox(height: 20),
            FadeTransition(
              key: const ValueKey('splash-copy'),
              opacity: _copyOpacity,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    context.l10n.appName,
                    textAlign: TextAlign.center,
                    style: Styles.logo.copyWith(
                      color: context.colors.accent,
                      height: 1.18,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    context.l10n.splashTagline,
                    textAlign: TextAlign.center,
                    style: Styles.paragraphMedium.copyWith(
                      color: context.colors.textSecondary,
                      height: 1.25,
                      // Spacing would pull apart the joined letters of Arabic.
                      letterSpacing:
                          Directionality.of(context) == TextDirection.rtl
                          ? 0
                          : 0.15,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
