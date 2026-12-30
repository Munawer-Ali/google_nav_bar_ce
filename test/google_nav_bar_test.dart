import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_nav_bar_ce/google_nav_bar.dart';

Widget _app({int selected = 0, ValueChanged<int>? onChange}) => MaterialApp(
      home: Scaffold(
        bottomNavigationBar: GNav(
          selectedIndex: selected,
          onTabChange: onChange,
          color: Colors.grey,
          activeColor: Colors.purple,
          tabs: const [
            GButton(icon: Icons.home, text: 'Home'),
            GButton(icon: Icons.search, text: 'Search'),
          ],
        ),
      ),
    );

Color? _iconColor(WidgetTester tester, IconData icon) =>
    tester.widget<Icon>(find.byIcon(icon).first).color;

void main() {
  testWidgets('active tab is fully active on the first frame', (tester) async {
    await tester.pumpWidget(_app());
    expect(_iconColor(tester, Icons.home), Colors.purple);
    expect(_iconColor(tester, Icons.search), Colors.grey);
  });

  testWidgets('tapping a tab changes the selection', (tester) async {
    int? changed;
    await tester.pumpWidget(_app(onChange: (i) => changed = i));
    await tester.tap(find.byIcon(Icons.search).first);
    await tester.pumpAndSettle();
    expect(changed, 1);
    expect(_iconColor(tester, Icons.search), Colors.purple);
    expect(_iconColor(tester, Icons.home), Colors.grey);
  });

  testWidgets('removing the bar during the animation does not throw',
      (tester) async {
    await tester.pumpWidget(_app());
    await tester.tap(find.byIcon(Icons.search).first);
    await tester.pump(const Duration(milliseconds: 50));
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 2));
    expect(tester.takeException(), isNull);
  });

  testWidgets('changing selectedIndex from outside moves the active tab (#77)',
      (tester) async {
    await tester.pumpWidget(_app(selected: 0));
    await tester.pumpWidget(_app(selected: 1));
    await tester.pumpAndSettle();
    expect(_iconColor(tester, Icons.search), Colors.purple);
    expect(_iconColor(tester, Icons.home), Colors.grey);
  });
}
