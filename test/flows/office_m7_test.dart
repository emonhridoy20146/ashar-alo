import 'package:ashar_alo/app/app.dart';
import 'package:ashar_alo/app/router.dart';
import 'package:ashar_alo/core/api/fake/fake_field_api.dart';
import 'package:ashar_alo/core/location/fix_grade.dart';
import 'package:ashar_alo/core/permissions/permission_service.dart';
import 'package:ashar_alo/features/admin/src/admin_screen.dart' show OfficeList;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

/// M7 office views on existing endpoints (coordinator 2026-12-14):
/// FR-MF-330 — staff on duty on a map (`GET /mf/location/latest`), each with fix time and accuracy grade;
/// FR-MF-329 — today's collections (`GET /mf/collections`) in labelled groups, never one unlabelled total.
void main() {
  Future<void> settle(WidgetTester t, {int rounds = 10}) async {
    for (var i = 0; i < rounds; i++) {
      await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 30)));
      await t.pump(const Duration(milliseconds: 100));
    }
  }

  Future<Harness> open(WidgetTester t, {bool manager = true}) async {
    final h = Harness();
    await t.runAsync(() => h.signIn(phone: manager ? FakeFieldApi.demoManagerPhone : '01712345678'));
    t.view.physicalSize = const Size(412, 1400) * 2;
    t.view.devicePixelRatio = 2;
    addTearDown(t.view.reset);
    await t.pumpWidget(UncontrolledProviderScope(container: h.container, child: const FieldApp(watchConnectivity: false)));
    await settle(t);
    return h;
  }

  Future<void> close(WidgetTester t, Harness h) async {
    await t.pumpWidget(const SizedBox.shrink());
    h.container.dispose();
    await t.pump(const Duration(milliseconds: 50));
  }

  Future<void> go(WidgetTester t, Harness h, String route) async {
    h.read(routerProvider).go(route);
    await settle(t);
  }

  void flagsOff(Harness h, List<String> off) {
    final a = h.read(accessProvider);
    h.read(accessProvider.notifier).set(flags: {...a.flags, for (final f in off) f: false});
  }

  testWidgets('on-duty list: each placed staff member shows the fix grade; break and old are said in words', (t) async {
    final h = await open(t);
    await go(t, h, '/admin/on-duty');
    expect(find.byType(FixGradeBadge), findsNWidgets(2), reason: 'Sajib and Rakib have a fix; Mitu has none');
    expect(find.byKey(const Key('fix-grade-good')), findsOneWidget);
    expect(find.byKey(const Key('fix-grade-poor')), findsOneWidget);
    expect(find.textContaining('বিরতিতে'), findsOneWidget);
    expect(find.text('এখনো অবস্থান নেই'), findsNothing);
    expect(find.byKey(const Key('office-on-duty-map')), findsOneWidget);
    await t.tap(find.byKey(const Key('office-on-duty-map')));
    await settle(t);
    expect(h.read(routerProvider).state.uri.path, '/admin/on-duty/map');
  });

  testWidgets('on-duty map: one mark per staff member with a place; a tap tells fix time, age and grade', (t) async {
    final h = await open(t);
    await go(t, h, '/admin/on-duty/map');
    expect(find.byKey(const ValueKey('office-map-staff-u-fs-021')), findsOneWidget);
    expect(find.byKey(const ValueKey('office-map-staff-u-fs-014')), findsOneWidget);
    expect(find.byKey(const ValueKey('office-map-staff-u-fs-022')), findsNothing, reason: 'no place, no mark');
    expect(find.text('1 জনের এখনো অবস্থান নেই'), findsOneWidget);
    expect(h.api.requestLog.where((r) => r == 'GET /location/latest'), isNotEmpty);
    await t.tap(find.byKey(const ValueKey('office-map-staff-u-fs-014')));
    await settle(t);
    expect(find.byKey(const Key('office-map-sheet')), findsOneWidget);
    expect(find.textContaining('শেষ অবস্থান'), findsOneWidget);
    expect(find.textContaining('25 মিনিট আগে'), findsOneWidget);
    expect(find.text('বিরতিতে'), findsOneWidget);
    expect(find.descendant(of: find.byKey(const Key('office-map-sheet')), matching: find.byKey(const Key('fix-grade-poor'))), findsOneWidget);
  });

  testWidgets('the map is gated like the list: location module off or no key → not allowed, nothing asked', (t) async {
    final h = await open(t);
    flagsOff(h, ['module.location']);
    final before = h.api.requestLog.where((r) => r == 'GET /location/latest').length;
    await go(t, h, '/admin/on-duty/map');
    expect(find.text('এটি দেখার বা করার অনুমতি আপনার নেই।'), findsOneWidget);
    expect(h.api.requestLog.where((r) => r == 'GET /location/latest').length, before);
  });

  testWidgets("today's collections: four labelled groups with their own sums, no single total", (t) async {
    final h = await open(t);
    await go(t, h, '/admin');
    expect(find.text('আজকের আদায়'), findsOneWidget, reason: 'hub link for holders of mf.collection.view');
    await go(t, h, '/admin/collections');
    expect(h.api.requestLog.where((r) => r == 'GET /collections'), isNotEmpty);
    // Groups and their labels.
    for (final k in ['posted', 'waiting', 'problem', 'voided']) {
      expect(find.byKey(ValueKey('office-col-group-$k')), findsOneWidget, reason: k);
    }
    // Posted = verified 1,800 + 3,200 + applied 500 = ৳5,500; waiting ৳2,500; problem ৳900 (today only).
    expect(find.descendant(of: find.byKey(const ValueKey('office-col-fig-posted')), matching: find.text('৳5,500')), findsOneWidget);
    expect(find.descendant(of: find.byKey(const ValueKey('office-col-fig-waiting')), matching: find.text('৳2,500')), findsOneWidget);
    expect(find.descendant(of: find.byKey(const ValueKey('office-col-fig-problem')), matching: find.text('৳900')), findsOneWidget);
    expect(find.text('জমা হয়েছে'), findsWidgets);
    expect(find.text('যাচাইয়ের অপেক্ষায়'), findsWidgets);
    expect(find.text('সমস্যা'), findsWidgets);
    expect(find.text('বাতিল বা ফেরত · হিসাবে নেই'), findsOneWidget);
    // No figure adds the groups together (৳8,900 counted, ৳9,300 with the voided one).
    expect(find.text('৳8,900'), findsNothing);
    expect(find.text('৳9,300'), findsNothing);
    // Yesterday's conflict is not today's.
    expect(find.byKey(const ValueKey('office-col-col-c1')), findsNothing);
    // The reason is in words; a row opens the member.
    expect(find.textContaining('ঋণ আগেই বন্ধ ছিল'), findsOneWidget);
    expect(find.textContaining('বাতিলের কারণ'), findsOneWidget);
    await t.tap(find.byKey(const ValueKey('office-col-col-a3')));
    await settle(t);
    expect(h.read(routerProvider).state.uri.path, '/customers/c-1005');
    await close(t, h);
  });

  testWidgets("today's collections are gated by mf.collection.view and module.collections; alone they do not open the office", (t) async {
    final h = await open(t);
    flagsOff(h, ['module.collections']);
    final before = h.api.requestLog.where((r) => r == 'GET /collections').length;
    await go(t, h, '/admin/collections');
    expect(find.text('এটি দেখার বা করার অনুমতি আপনার নেই।'), findsOneWidget);
    expect(h.api.requestLog.where((r) => r == 'GET /collections').length, before);
    expect(OfficeList.collections.opensOffice, isFalse, reason: 'officers hold mf.collection.view for their own receipts');
  });
}
