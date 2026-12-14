import 'package:ashar_alo/core/theme/alo_icons.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ashar_alo/app/app.dart';
import 'package:ashar_alo/app/router.dart';
import 'package:ashar_alo/core/location/location_engine.dart';
import 'package:ashar_alo/core/providers.dart';
import 'package:ashar_alo/features/customers/customers.dart';

import 'helpers.dart';

/// The ride-app style pin screen (FR-CUS-011): the map moves under a fixed
/// pin, typed coordinates jump there, and "Set pin" saves a map proposal.
void main() {
  Future<void> settle(WidgetTester t, {int rounds = 10}) async {
    for (var i = 0; i < rounds; i++) {
      await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 30)));
      await t.pump(const Duration(milliseconds: 100));
    }
  }

  final coords = find.byWidgetPredicate((w) => w is Text && RegExp(r'^\d+\.\d{5}, \d+\.\d{5}$').hasMatch(w.data ?? ''));
  String shown(WidgetTester t) => t.widget<Text>(coords).data!;

  testWidgets('drag the map, type coordinates, set the pin of a customer without a location', (t) async {
    final h = Harness();
    await t.runAsync(h.signIn);
    t.view.physicalSize = const Size(412, 892) * 2;
    t.view.devicePixelRatio = 2;
    addTearDown(t.view.reset);
    await t.pumpWidget(UncontrolledProviderScope(container: h.container, child: const FieldApp(watchConnectivity: false)));
    await settle(t);
    h.read(routerProvider).go('/customers/c-1010');
    await settle(t);
    // The member header is taller with the samity and father's name lines: bring the row into view first.
    await t.ensureVisible(find.text('লোকেশন দিন').first);
    await settle(t, rounds: 2);
    await t.tap(find.text('লোকেশন দিন').first);
    await settle(t);

    expect(find.byType(FlutterMap), findsOneWidget);
    final start = shown(t);
    await t.drag(find.byType(FlutterMap), const Offset(-120, 80));
    await settle(t, rounds: 4);
    expect(shown(t), isNot(start), reason: 'the point under the pin follows the map');

    // Coordinates shared by the customer, longitude first by mistake.
    await t.tap(find.byIcon(AloIcons.edit_location_alt_rounded));
    await settle(t, rounds: 3);
    await t.enterText(find.byType(TextField).last, 'nonsense');
    await t.tap(find.text('যান'));
    await settle(t, rounds: 3);
    expect(find.text('এই কো-অর্ডিনেট পড়া যায়নি।'), findsOneWidget);
    await t.enterText(find.byType(TextField).last, '90.36002, 22.71001');
    await t.tap(find.text('যান'));
    await settle(t, rounds: 4);
    expect(shown(t), '22.71001, 90.36002');
    expect(find.text('এই কাস্টমারের লোকেশন নেই: পাঠানোর সাথে সাথে পিন বসে যাবে।'), findsOneWidget);

    await t.tap(find.text('পিন বসান'));
    await settle(t);
    expect(find.byType(FlutterMap), findsNothing, reason: 'back on the customer');
    final rows = await t.runAsync(() {
      final db = h.read(databaseProvider);
      return db.select(db.locationProposals).get();
    });
    expect(rows!.single.customerId, 'c-1010');
    expect(rows.single.method, 'map');
    expect(rows.single.lat, closeTo(22.71001, 1e-6));
    expect(rows.single.lng, closeTo(90.36002, 1e-6));
    expect(rows.single.deviceGeoJson, isNotNull, reason: 'where the phone was goes along');

    await t.pumpWidget(const SizedBox.shrink());
    h.container.dispose();
    await t.pump(const Duration(milliseconds: 50));
  });


  Future<void> openPinOfPinnedCustomer(WidgetTester t, Harness h) async {
    await t.runAsync(h.signIn);
    t.view.physicalSize = const Size(412, 892) * 2;
    t.view.devicePixelRatio = 2;
    addTearDown(t.view.reset);
    await t.pumpWidget(UncontrolledProviderScope(container: h.container, child: const FieldApp(watchConnectivity: false)));
    await settle(t);
    final c = (await t.runAsync(() => h.read(customerRepositoryProvider).watchAll().first))!.firstWhere((c) => c.pinUsable);
    h.read(routerProvider).go('/customers/${c.id}/pin');
    await settle(t);
    expect(find.byType(FlutterMap), findsOneWidget);
  }

  Future<void> close(WidgetTester t, Harness h) async {
    await t.pumpWidget(const SizedBox.shrink());
    h.container.dispose();
    await t.pump(const Duration(milliseconds: 50));
  }

  testWidgets('a user who can approve pins sees "Set pin" and no manager step, even for a customer with a pin', (t) async {
    final h = Harness();
    h.api.staffPinApproval = 'always';
    h.api.pinApprover = true;
    await openPinOfPinnedCustomer(t, h);

    expect(find.text('পিন বসান'), findsOneWidget);
    expect(find.text('অনুমোদনের জন্য পাঠান'), findsNothing);
    expect(find.text('আপনি পিন অনুমোদন করতে পারেন: পাঠানোর সাথে সাথে পিন বসে যাবে।'), findsOneWidget);
    expect(find.text('নতুন পিন বসার আগে ম্যানেজার দেখে নেবেন।'), findsNothing);

    await t.tap(find.text('পিন বসান'));
    await settle(t, rounds: 3);
    expect(find.text('সেভ হয়েছে। পাঠানোর সাথে সাথে পিন বসে যাবে।'), findsOneWidget);
    await close(t, h);
  });

  testWidgets('field staff moving an existing pin send it for approval', (t) async {
    final h = Harness();
    await openPinOfPinnedCustomer(t, h);

    expect(find.text('অনুমোদনের জন্য পাঠান'), findsOneWidget);
    expect(find.text('পিন বসান'), findsNothing);
    expect(find.text('নতুন পিন বসার আগে ম্যানেজার দেখে নেবেন।'), findsOneWidget);

    await t.tap(find.text('অনুমোদনের জন্য পাঠান'));
    await settle(t, rounds: 3);
    expect(find.text('পাঠানো হয়েছে। ম্যানেজার অনুমোদন দিলে পিন বদলাবে।'), findsOneWidget);
    await close(t, h);
  });

  // FR-MF-176 (owner 2026-12-13): a poor fix is explained, never refused silently, and never blocks the pin.
  testWidgets('poor GPS fix: graded ±m, warning with retry and place-on-map, and the pin can still be sent', (t) async {
    final h = Harness();
    final engine = h.read(locationEngineProvider) as FakeLocationEngine
      ..fix = GeoFix(lat: 22.7105, lng: 90.3495, accuracyM: 250, fixAt: testNow);
    await t.runAsync(h.signIn);
    t.view.physicalSize = const Size(412, 892) * 2;
    t.view.devicePixelRatio = 2;
    addTearDown(t.view.reset);
    await t.pumpWidget(UncontrolledProviderScope(container: h.container, child: const FieldApp(watchConnectivity: false)));
    await settle(t);
    h.read(routerProvider).go('/customers/c-1010/pin');
    await settle(t);
    expect(find.byType(FlutterMap), findsOneWidget);

    // The mark: icon + word + ± metres, never colour alone.
    expect(find.byKey(const Key('fix-grade-poor')), findsOneWidget);
    expect(find.text('দুর্বল · ±250 মি'), findsOneWidget);
    expect(find.byKey(const Key('pin-poor-fix')), findsOneWidget);
    expect(find.textContaining('ফোনের অবস্থান দুর্বল (±250 মি)'), findsOneWidget);

    // Retry asks the GPS again (the new figure shows it); still poor → the warning stays.
    engine.fix = GeoFix(lat: 22.7106, lng: 90.3496, accuracyM: 180, fixAt: testNow);
    await t.ensureVisible(find.byKey(const Key('pin-poor-fix-retry')));
    await settle(t, rounds: 2);
    await t.tap(find.byKey(const Key('pin-poor-fix-retry')));
    await settle(t);
    expect(find.text('দুর্বল · ±180 মি'), findsOneWidget);
    expect(find.byKey(const Key('pin-poor-fix')), findsOneWidget);

    // Place on the map: the warning steps aside for the drag hint; the map still moves under the pin.
    await t.ensureVisible(find.byKey(const Key('pin-poor-fix-map')));
    await settle(t, rounds: 2);
    await t.tap(find.byKey(const Key('pin-poor-fix-map')));
    await settle(t, rounds: 3);
    expect(find.byKey(const Key('pin-poor-fix')), findsNothing);
    expect(find.byKey(const Key('pin-place-on-map-hint')), findsOneWidget);
    final start = shown(t);
    await t.drag(find.byType(FlutterMap), const Offset(-60, 40));
    await settle(t, rounds: 4);
    expect(shown(t), isNot(start));

    // Nothing blocked: the pin is saved as before.
    final send = find.widgetWithText(FilledButton, 'পিন বসান');
    expect(t.widget<FilledButton>(send).onPressed, isNotNull);
    await t.tap(send);
    await settle(t);
    final rows = await t.runAsync(() {
      final db = h.read(databaseProvider);
      return db.select(db.locationProposals).get();
    });
    expect(rows!.single.customerId, 'c-1010');
    expect(rows.single.method, 'map');
    await close(t, h);
  });

  testWidgets('a retry that brings a good fix clears the warning; a good fix shows its mark only', (t) async {
    final h = Harness();
    final engine = h.read(locationEngineProvider) as FakeLocationEngine
      ..fix = GeoFix(lat: 22.7105, lng: 90.3495, accuracyM: 140, fixAt: testNow);
    await t.runAsync(h.signIn);
    t.view.physicalSize = const Size(412, 892) * 2;
    t.view.devicePixelRatio = 2;
    addTearDown(t.view.reset);
    await t.pumpWidget(UncontrolledProviderScope(container: h.container, child: const FieldApp(watchConnectivity: false)));
    await settle(t);
    h.read(routerProvider).go('/customers/c-1010/pin');
    await settle(t);
    expect(find.byKey(const Key('pin-poor-fix')), findsOneWidget);
    engine.fix = GeoFix(lat: 22.7105, lng: 90.3495, accuracyM: 8, fixAt: testNow);
    await t.ensureVisible(find.byKey(const Key('pin-poor-fix-retry')));
    await settle(t, rounds: 2);
    await t.tap(find.byKey(const Key('pin-poor-fix-retry')));
    await settle(t);
    expect(find.byKey(const Key('pin-poor-fix')), findsNothing);
    expect(find.byKey(const Key('fix-grade-good')), findsOneWidget);
    expect(find.text('ভালো · ±8 মি'), findsOneWidget);
    await close(t, h);
  });
}

