import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:roshita/core/widgets/tab_switcher.dart';

Widget _app(String current, {bool rtl = false, bool still = false}) =>
    MaterialApp(
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(disableAnimations: still),
        child: Directionality(
          textDirection: rtl ? TextDirection.rtl : TextDirection.ltr,
          child: child!,
        ),
      ),
      home: Scaffold(
        body: SizedBox(
          width: 400,
          height: 200,
          child: TabSwitcher<String>(
            tabs: const ['a', 'b', 'c'],
            current: current,
            child: Center(child: Text('page $current')),
          ),
        ),
      ),
    );

/// Where the left edge of a page's text sits, as a share of the width.
double _x(WidgetTester tester, String page) =>
    tester.getCenter(find.text(page)).dx;

void main() {
  testWidgets('a later tab comes in from the end, a full page, with the old '
      'one going out together', (tester) async {
    await tester.pumpWidget(_app('a'));
    await tester.pumpWidget(_app('b'));
    await tester.pump(TabSwitcher.duration ~/ 2);
    // Halfway, both are on the move and neither has faded.
    final oldPage = _x(tester, 'page a');
    final newPage = _x(tester, 'page b');
    expect(oldPage, lessThan(200));
    expect(newPage, greaterThan(200));
    // A page is a whole width apart from the other.
    expect(newPage - oldPage, closeTo(400, 1));
    expect(
      find.descendant(
        of: find.byType(TabSwitcher<String>),
        matching: find.byType(FadeTransition),
      ),
      findsNothing,
    );

    await tester.pumpAndSettle();
    expect(find.text('page a'), findsNothing);
    expect(_x(tester, 'page b'), closeTo(200, 1));
  });

  testWidgets('an earlier tab comes in from the start', (tester) async {
    await tester.pumpWidget(_app('c'));
    await tester.pumpWidget(_app('a'));
    await tester.pump(TabSwitcher.duration ~/ 2);
    expect(_x(tester, 'page a'), lessThan(_x(tester, 'page c')));
    await tester.pumpAndSettle();
    expect(find.text('page c'), findsNothing);
  });

  testWidgets('in Arabic the sides are swapped', (tester) async {
    await tester.pumpWidget(_app('a', rtl: true));
    await tester.pumpWidget(_app('b', rtl: true));
    await tester.pump(TabSwitcher.duration ~/ 2);
    expect(_x(tester, 'page b'), lessThan(_x(tester, 'page a')));
    await tester.pumpAndSettle();
  });

  testWidgets('does not slide when less motion is asked for', (tester) async {
    await tester.pumpWidget(_app('a', still: true));
    await tester.pumpWidget(_app('b', still: true));
    await tester.pump();
    expect(find.text('page a'), findsNothing);
    expect(_x(tester, 'page b'), closeTo(200, 1));
  });
}
