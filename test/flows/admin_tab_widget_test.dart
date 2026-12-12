import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ashar_alo/app/app.dart';
import 'package:ashar_alo/core/ui/alo_dock.dart';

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

  // Design v2 (ADR-MF-020): the dock always has four places and the collect button; the office (FR-MF-307) is a
  // row under "আরও", shown only to holders of an office key.
  Finder dockPlaces() => find.descendant(of: find.byType(AloDock), matching: find.byWidgetPredicate((w) => w.key is ValueKey<String> && (w.key! as ValueKey<String>).value.startsWith('dock-place-')));

  testWidgets('a field user has four places in the dock and no Admin under More', (t) async {
    await open(t);
    expect(dockPlaces(), findsNWidgets(4));
    expect(find.text('অ্যাডমিন'), findsNothing);
    await t.tap(find.text('আরও').last);
    await settle(t);
    expect(find.text('অ্যাডমিন'), findsNothing);
    expect(find.byKey(const Key('me-office')), findsNothing);
  });

  testWidgets('an office user gets the Admin entry under More with today\'s numbers, and the pin list decides online', (t) async {
    final h = await open(t, office: true);
    expect(dockPlaces(), findsNWidgets(4));
    await t.tap(find.text('আরও').last);
    await settle(t);
    await t.tap(find.byKey(const Key('me-office')));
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
