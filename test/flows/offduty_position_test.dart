import 'package:ashar_alo/app/app.dart';
import 'package:ashar_alo/core/location/location_engine.dart';
import 'package:ashar_alo/core/providers.dart';
import 'package:ashar_alo/features/attendance/attendance.dart';
import 'package:ashar_alo/features/customers/customers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

/// FR-MF-177 (CLAUDE.md §2.7, coordinator 2026-12-14): off duty the shared customer providers read no position at
/// all — not even the phone's last known one — so lists and the member page show without a distance. On duty the
/// distances come back. Nothing else is hidden or blocked.
void main() {
  Future<void> settle(WidgetTester t, {int rounds = 8}) async {
    for (var i = 0; i < rounds; i++) {
      await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 30)));
      await t.pump(const Duration(milliseconds: 100));
    }
  }

  final here = GeoFix(lat: 22.7105, lng: 90.3495, accuracyM: 12, fixAt: testNow);

  testWidgets('off duty: no position read, no distances; on duty: read and distances shown', (t) async {
    final h = Harness();
    final engine = h.read(locationEngineProvider) as FakeLocationEngine..fix = here;
    await t.runAsync(h.signIn);
    t.view.physicalSize = const Size(412, 900) * 2;
    t.view.devicePixelRatio = 2;
    addTearDown(t.view.reset);
    await t.pumpWidget(UncontrolledProviderScope(container: h.container, child: const FieldApp(watchConnectivity: false)));
    await settle(t);

    expect(h.read(mayReadPositionProvider), isFalse);
    expect(engine.lastKnownCalls, 0, reason: 'off duty nothing reads the last known position');
    expect(engine.currentFixCalls, 0, reason: 'off duty nothing asks the GPS');
    final offDuty = h.read(allCustomersProvider).value!;
    expect(offDuty, isNotEmpty);
    expect(offDuty.where((c) => c.hasPin), isNotEmpty, reason: 'the demo needs pinned members');
    expect(offDuty.every((c) => c.distanceM == null), isTrue, reason: 'no distance off duty');
    // The list itself still shows every member (nothing hidden).
    expect(offDuty.length, h.read(allCustomersProvider).value!.length);

    await t.runAsync(() => h.read(attendanceServiceProvider).record(AttendanceEventType.workIn, fix: here, selfie: testJpeg()));
    await settle(t);
    expect(h.read(mayReadPositionProvider), isTrue);
    expect(engine.lastKnownCalls, greaterThan(0));
    final onDuty = h.read(allCustomersProvider).value!;
    expect(onDuty.length, offDuty.length);
    expect(onDuty.where((c) => c.hasPin).every((c) => c.distanceM != null), isTrue, reason: 'on duty pinned members get a distance');

    await t.pumpWidget(const SizedBox.shrink());
    h.container.dispose();
    await t.pump(const Duration(milliseconds: 50));
  });
}
