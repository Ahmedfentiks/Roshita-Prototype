import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:roshita/core/widgets/split_page_transition.dart';

const _red = Color(0xFFFF0000);
const _blue = Color(0xFF0000FF);

final _boundary = GlobalKey();
final _navigator = GlobalKey<NavigatorState>();

Widget _app({bool still = false}) => MaterialApp(
  navigatorKey: _navigator,
  theme: ThemeData(
    pageTransitionsTheme: PageTransitionsTheme(
      builders: {
        for (final platform in TargetPlatform.values)
          platform: const SplitPageTransitionsBuilder(),
      },
    ),
  ),
  builder: (context, child) => MediaQuery(
    data: MediaQuery.of(context).copyWith(disableAnimations: still),
    child: RepaintBoundary(key: _boundary, child: child),
  ),
  home: const ColoredBox(color: _red, child: SizedBox.expand()),
);

Route<void> _blueRoute() => MaterialPageRoute<void>(
  builder: (_) => const ColoredBox(color: _blue, child: SizedBox.expand()),
);

/// The color of the screen at [x], as a share of its width.
Future<Color> _colorAt(WidgetTester tester, double x) async {
  final boundary = tester.renderObject<RenderRepaintBoundary>(
    find.byKey(_boundary),
  );
  final color = await tester.runAsync(() async {
    final image = await boundary.toImage();
    final data = (await image.toByteData(format: ui.ImageByteFormat.rawRgba))!;
    final px = (x * (image.width - 1)).round();
    final py = image.height ~/ 2;
    final i = (py * image.width + px) * 4;
    return Color.fromARGB(
      data.getUint8(i + 3),
      data.getUint8(i),
      data.getUint8(i + 1),
      data.getUint8(i + 2),
    );
  });
  return color!;
}

void main() {
  testWidgets('going forward, the new page opens from the middle while the '
      'old one breaks apart to the edges', (tester) async {
    await tester.pumpWidget(_app());
    expect(await _colorAt(tester, 0.5), _red);

    unawaited(_navigator.currentState!.push(_blueRoute()));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 150));
    // Halfway: a band of the new page in the middle, the old page either side.
    expect(await _colorAt(tester, 0.5), _blue);
    expect(await _colorAt(tester, 0.05), _red);
    expect(await _colorAt(tester, 0.95), _red);

    await tester.pumpAndSettle();
    for (final x in [0.05, 0.5, 0.95]) {
      expect(await _colorAt(tester, x), _blue, reason: '$x');
    }
  });

  testWidgets('going back plays it in reverse: the new page closes in on the '
      'middle', (tester) async {
    await tester.pumpWidget(_app());
    unawaited(_navigator.currentState!.push(_blueRoute()));
    await tester.pumpAndSettle();

    _navigator.currentState!.pop();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 150));
    expect(await _colorAt(tester, 0.5), _blue);
    expect(await _colorAt(tester, 0.05), _red);
    expect(await _colorAt(tester, 0.95), _red);

    await tester.pumpAndSettle();
    for (final x in [0.05, 0.5, 0.95]) {
      expect(await _colorAt(tester, x), _red, reason: '$x');
    }
  });

  testWidgets('both halves move together, so the band is the same width on '
      'each side of the middle', (tester) async {
    await tester.pumpWidget(_app());
    unawaited(_navigator.currentState!.push(_blueRoute()));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 150));
    // Mirror points around the middle have the same page.
    for (final distance in [0.1, 0.2, 0.4]) {
      expect(
        await _colorAt(tester, 0.5 - distance),
        await _colorAt(tester, 0.5 + distance),
        reason: '$distance',
      );
    }
    await tester.pumpAndSettle();
  });

  testWidgets('no effect when less motion is asked for', (tester) async {
    await tester.pumpWidget(_app(still: true));
    unawaited(_navigator.currentState!.push(_blueRoute()));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 150));
    // The page is not drawn in halves: it is whole, or not yet there.
    final edge = await _colorAt(tester, 0.05);
    final middle = await _colorAt(tester, 0.5);
    expect(edge, middle);
    await tester.pumpAndSettle();
  });
}
