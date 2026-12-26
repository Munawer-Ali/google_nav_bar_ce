import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_nav_bar_ce/google_nav_bar.dart';

void main() {
  testWidgets('long labels on a narrow screen do not overflow',
      (tester) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        bottomNavigationBar: GNav(
          gap: 8,
          padding: const EdgeInsets.all(16),
          tabs: const [
            GButton(icon: Icons.home, text: 'Главная страница'),
            GButton(icon: Icons.favorite, text: 'Избранное'),
            GButton(icon: Icons.search, text: 'Поиск'),
            GButton(icon: Icons.person, text: 'Профиль'),
          ],
        ),
      ),
    ));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await tester.tap(find.byIcon(Icons.search).last);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  testWidgets('a disabled tab cannot be selected', (tester) async {
    final changes = <int>[];
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        bottomNavigationBar: GNav(
          onTabChange: changes.add,
          tabs: const [
            GButton(icon: Icons.home, text: 'Home'),
            GButton(icon: Icons.lock, text: 'Account', enabled: false),
          ],
        ),
      ),
    ));
    await tester.tap(find.byIcon(Icons.lock).last, warnIfMissed: false);
    await tester.pumpAndSettle();
    expect(changes, isEmpty);
  });
}
