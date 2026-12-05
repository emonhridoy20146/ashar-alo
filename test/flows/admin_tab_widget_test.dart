import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ashar_alo/app/app.dart';

import 'helpers.dart';

/// FR-MF-307: the fifth tab is there only for an office key, opens on today's numbers and works down to the lists.
void main() {
  Future<void> settle(WidgetTester t, {int rounds = 10}) async {
    for (var i = 0; i < rounds; i++) {
      await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 30)));
      await t.pump(const Duration(milliseconds: 100));
    }
  }

  Future<Harness> open(WidgetTester t, {bool office = false}) async {
    final h = Harness();
    if (office) h.api.extraPermissions.addAll(['mf.report.view', 'mf.pin.approve', 'mf.inbox.view']);
    await t.runAsync(h.signIn);
    t.view.physicalSize = const Size(412, 892) * 2;
    t.view.devicePixelRatio = 2;
    addTearDown(t.view.reset);
    await t.pumpWidget(UncontrolledProviderScope(container: h.container, child: const FieldApp(watchConnectivity: false)));
    await settle(t);
    return h;
  }

  testWidgets('a field user has four tabs and no Admin', (t) async {
    await open(t);
    expect(find.descendant(of: find.byType(NavigationBar), matching: find.byType(NavigationDestination)), findsNWidgets(4));
    expect(find.text('অ্যাডমিন'), findsNothing);
  });

  testWidgets('an office user gets the Admin tab with today\'s numbers, and the pin list decides online', (t) async {
    final h = await open(t, office: true);
    expect(find.descendant(of: find.byType(NavigationBar), matching: find.byType(NavigationDestination)), findsNWidgets(5));
    await t.tap(find.text('অ্যাডমিন').last);
    await settle(t);
    expect(find.text('আজ আদায়'), findsOneWidget);
    expect(find.text('আদায়ের দ্বন্দ্ব'), findsOneWidget);

    await t.tap(find.text('পিন অনুমোদন').last);
    await settle(t);
    expect(find.text('রফিক'), findsOneWidget);
    await t.tap(find.text('অনুমোদন'));
    await settle(t);
    expect(find.text('কোনো পিন বদল অপেক্ষায় নেই'), findsOneWidget);
    expect(h.api.adminPins.single['status'], 'approved');
  });
}
