import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/widgets/app_background.dart';

class AppScaffold extends StatelessWidget {
  const AppScaffold({
    super.key,
    required this.body,
    this.decoration = BackgroundDecoration.none,
    this.backgroundColor,
    this.bottomNavigationBar,
    this.floatingActionButton,
    this.floatingActionButtonLocation,
  });

  final Widget body;
  final BackgroundDecoration decoration;
  final Color? backgroundColor;
  final Widget? bottomNavigationBar;
  final Widget? floatingActionButton;
  final FloatingActionButtonLocation? floatingActionButtonLocation;

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    return ColoredBox(
      color: backgroundColor ?? palette.background,
      child: CustomPaint(
        painter: AppBackgroundPainter(
          decoration: decoration,
          palette: palette,
          mirrored: Directionality.of(context) == TextDirection.rtl,
        ),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          bottomNavigationBar: bottomNavigationBar,
          floatingActionButton: floatingActionButton,
          floatingActionButtonLocation: floatingActionButtonLocation,
          body: SafeArea(child: body),
        ),
      ),
    );
  }
}
