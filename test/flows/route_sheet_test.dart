import 'dart:async';

import 'package:ashar_alo/app/app.dart';
import 'package:ashar_alo/app/router.dart';
import 'package:ashar_alo/core/location/location_engine.dart';
import 'package:ashar_alo/core/providers.dart';
import 'package:ashar_alo/features/attendance/attendance.dart';
import 'package:ashar_alo/features/customers/customers.dart';
import 'package:ashar_alo/features/route/src/domain/route_order.dart';
import 'package:ashar_alo/features/route/src/route_sheet_screen.dart' show routeDueMembersProvider;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

/// FR-MF-327: the day's route — today's due members nearest first on duty, the usual order off duty with no GPS read,
/// members without a pin apart, every row opening the member.
void main() {
  Future<void> settle(WidgetTester t, {int rounds = 8}) async {
    for (var i = 0; i < rounds; i++) {
      await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 30)));
      await t.pump(const Duration(milliseconds: 100));
    }
  }

  // Near the demo members (Barishal), good accuracy.
  final here = GeoFix(lat: 22.7105, lng: 90.3495, accuracyM: 12, fixAt: testNow);

  Future<(Harness, FakeLocationEngine)> open(WidgetTester t, {bool workIn = true, GeoFix? fix, bool noFix = false, Size size = const Size(412, 4000)}) async {
    final h = Harness();
    // The test container's fake GPS, which counts every read.
    final engine = h.read(locationEngineProvider) as FakeLocationEngine
      ..fix = fix ?? here
      ..noFix = noFix;
    await t.runAsync(() async {
      await h.signIn();
      if (workIn) await h.read(attendanceServiceProvider).record(AttendanceEventType.workIn, fix: here, selfie: testJpeg());
    });
    t.view.physicalSize = size * 2;
    t.view.devicePixelRatio = 2;
    addTearDown(t.view.reset);
    await t.pumpWidget(UncontrolledProviderScope(container: h.container, child: const FieldApp(watchConnectivity: false)));
    await settle(t);
    return (h, engine);
  }

  Future<void> close(WidgetTester t, Harness h) async {
    await t.pumpWidget(const SizedBox.shrink());
    h.container.dispose();
    await t.pump(const Duration(milliseconds: 50));
  }

  List<Customer> dueOf(Harness h) => h.read(routeDueMembersProvider('bn')).value!;

  testWidgets('on duty: nearest first from a fresh fix, with its grade; legs, total, and the no-pin members apart', (t) async {
    final (h, engine) = await open(t);
    final due = dueOf(h);
    expect(due.where((c) => c.hasPin), isNotEmpty, reason: 'the demo day needs due members with a pin');
    final before = engine.currentFixCalls;
    unawaited(h.read(routerProvider).push('/route'));
    await settle(t);
    expect(engine.currentFixCalls, before + 1, reason: 'one fresh fix when the page opens on duty');
    expect(find.text('আজকের রুট'), findsWidgets);
    expect(find.byKey(const Key('fix-grade-good')), findsOneWidget);
    expect(find.byKey(const Key('route-note-off-duty')), findsNothing);

    final plan = planRoute([for (final c in due) RouteMember(id: c.id, lat: c.hasPin ? c.row.lat : null, lng: c.hasPin ? c.row.lng : null)], startLat: here.lat, startLng: here.lng);
    // The rows stand in the plan's order, the first one the nearest.
    final ys = [for (final s in plan.stops) t.getTopLeft(find.byKey(ValueKey('route-stop-${s.member.id}'))).dy];
    for (var i = 1; i < ys.length; i++) {
      expect(ys[i], greaterThan(ys[i - 1]));
    }
    final nearest = due.where((c) => c.hasPin).map((c) => distanceMeters(here.lat, here.lng, c.row.lat!, c.row.lng!)).reduce((a, b) => a < b ? a : b);
    expect(plan.stops.first.legM, nearest);
    expect(find.textContaining('আপনার থেকে'), findsOneWidget);
    expect(find.descendant(of: find.byKey(const Key('route-fig-total')), matching: find.textContaining('কিমি')), findsOneWidget);
    expect(plan.unpinned, isNotEmpty, reason: 'the demo day has a due member without a pin');
    {
      expect(find.byKey(const Key('route-no-pin')), findsOneWidget);
      final head = t.getTopLeft(find.byKey(const Key('route-no-pin'))).dy;
      expect(head, greaterThan(ys.last));
      for (final m in plan.unpinned) {
        expect(t.getTopLeft(find.byKey(ValueKey('route-nopin-${m.id}'))).dy, greaterThan(head));
        expect(find.byKey(ValueKey('route-nav-${m.id}')), findsNothing);
      }
    }
    // 48 dp targets for the two actions.
    final first = plan.stops.first.member.id;
    expect(t.getSize(find.byKey(ValueKey('route-nav-$first'))).height, greaterThanOrEqualTo(48));
    expect(t.getSize(find.byKey(ValueKey('route-collect-$first'))).height, greaterThanOrEqualTo(48));
    expect(find.bySemanticsLabel(RegExp(r': পথ দেখুন$')), findsWidgets);
    expect(t.takeException(), isNull);

    // A row opens the member; collect opens the collect flow.
    await t.tap(find.descendant(of: find.byKey(ValueKey('route-stop-$first')), matching: find.byType(CustomerTile)));
    await settle(t);
    expect(h.read(routerProvider).state.uri.path, '/customers/$first');
    h.read(routerProvider).pop();
    await settle(t);
    await t.tap(find.byKey(ValueKey('route-collect-$first')));
    await settle(t);
    expect(h.read(routerProvider).state.uri.path, '/collect/$first');
    await close(t, h);
  });

  testWidgets('off duty: no GPS read at all, the usual order, and the note that duty sorts by distance', (t) async {
    final (h, engine) = await open(t, workIn: false);
    final due = dueOf(h);
    final current = engine.currentFixCalls, last = engine.lastKnownCalls;
    unawaited(h.read(routerProvider).push('/route'));
    await settle(t);
    expect(engine.currentFixCalls, current, reason: 'off duty the route never asks the GPS');
    expect(engine.lastKnownCalls, last, reason: 'nor the last known position');
    expect(find.byKey(const Key('route-note-off-duty')), findsOneWidget);
    expect(find.text('ডিউটি শুরু করলে দূরত্ব অনুযায়ী সাজানো হবে'), findsOneWidget);
    expect(find.byKey(const Key('route-relocate')), findsNothing);
    expect(find.byKey(const Key('fix-grade-good')), findsNothing);
    expect(find.textContaining('আপনার থেকে'), findsNothing);
    expect(find.descendant(of: find.byKey(const Key('route-fig-total')), matching: find.text('—')), findsOneWidget);
    // The usual order: as given (samity, then name), pinned first.
    final pinned = [for (final c in due) if (c.hasPin) c.id];
    final ys = [for (final id in pinned) t.getTopLeft(find.byKey(ValueKey('route-stop-$id'))).dy];
    for (var i = 1; i < ys.length; i++) {
      expect(ys[i], greaterThan(ys[i - 1]));
    }
    expect(t.takeException(), isNull);
    await close(t, h);
  });

  testWidgets('on duty without a fix: the list is still there in the usual order, with a retry; nothing blocks', (t) async {
    final (h, engine) = await open(t, noFix: true);
    unawaited(h.read(routerProvider).push('/route'));
    await settle(t);
    expect(find.byKey(const Key('route-note-no-fix')), findsOneWidget);
    expect(find.byKey(const Key('route-list')), findsOneWidget);
    final pinned = dueOf(h).where((c) => c.hasPin).toList();
    expect(find.byKey(ValueKey('route-stop-${pinned.first.id}')), findsOneWidget);
    final before = engine.currentFixCalls;
    await t.tap(find.text('আবার অবস্থান নিন').last);
    await settle(t);
    expect(engine.currentFixCalls, before + 1);
    expect(t.takeException(), isNull);
    await close(t, h);
  });

  testWidgets('a poor fix is marked poor and still sorts the list', (t) async {
    final (h, _) = await open(t, fix: GeoFix(lat: here.lat, lng: here.lng, accuracyM: 250, fixAt: testNow));
    unawaited(h.read(routerProvider).push('/route'));
    await settle(t);
    expect(find.byKey(const Key('fix-grade-poor')), findsOneWidget);
    expect(find.textContaining('আপনার থেকে'), findsOneWidget);
    await close(t, h);
  });

  testWidgets('entries: a shortcut on Today and a book in the Ledger', (t) async {
    final (h, _) = await open(t, size: const Size(412, 1600));
    expect(find.descendant(of: find.byKey(const Key('quick-grid')), matching: find.text('আজকের রুট')), findsOneWidget);
    h.read(routerProvider).go('/khata');
    await settle(t);
    final book = find.byKey(const ValueKey('khata-book-route'));
    expect(book, findsOneWidget);
    await t.tap(book);
    await settle(t);
    expect(h.read(routerProvider).state.uri.path, '/route');
    await close(t, h);
  });
}
