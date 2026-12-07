import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:roshita/main.dart';

/// Moving around the app in widget tests.

const phone = Size(390, 844);

/// Pumps fixed durations, since a spinner would keep `pumpAndSettle` waiting.
Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 12; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> openApp(
  WidgetTester tester,
  String location, {
  Size size = phone,
}) async {
  tester.view
    ..physicalSize = size
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(RoshitaApp(initialLocation: location));
  await settle(tester);
}

GoRouter routerOf(WidgetTester tester) =>
    GoRouter.of(tester.element(find.byType(Scaffold).last));

String locationOf(WidgetTester tester) =>
    routerOf(tester).routerDelegate.currentConfiguration.last.matchedLocation;

/// Scrolls to a widget, building it first when it is further down.
Future<void> reveal(WidgetTester tester, Finder finder) async {
  if (finder.evaluate().isEmpty) {
    await tester.scrollUntilVisible(
      finder,
      200,
      scrollable: find.byType(Scrollable).first,
    );
  }
  await tester.ensureVisible(finder.last);
  await tester.pump();
}

Future<void> tapShown(WidgetTester tester, Finder finder) async {
  await reveal(tester, finder);
  await tester.tap(finder.last);
  await settle(tester);
}

Future<void> tapText(WidgetTester tester, String text) =>
    tapShown(tester, find.text(text));

/// Scrolls through the whole page so that every part of it is laid out.
Future<void> scrollThrough(WidgetTester tester) async {
  for (var i = 0; i < 6; i++) {
    final scrollables = find.byType(CustomScrollView).evaluate().isNotEmpty
        ? find.byType(CustomScrollView)
        : find.byType(SingleChildScrollView);
    if (scrollables.evaluate().isEmpty) return;
    await tester.drag(
      scrollables.first,
      const Offset(0, -300),
      warnIfMissed: false,
    );
    await tester.pump(const Duration(milliseconds: 100));
  }
}
