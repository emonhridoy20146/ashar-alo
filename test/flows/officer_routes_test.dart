import 'dart:async';

import 'package:ashar_alo/app/app.dart';
import 'package:ashar_alo/app/router.dart';
import 'package:ashar_alo/core/providers.dart';
import 'package:ashar_alo/core/settings/ui_prefs.dart';
import 'package:ashar_alo/features/attendance/attendance.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

/// Officer audit round 3 (2026-12-14): every page a field officer can reach opens on the demo data — no crash, no
/// Flutter error box, no "page not found" — in Bangla, on duty, at a phone size and at font scale 1.3.
void main() {
  Future<void> settle(WidgetTester t, {int rounds = 8}) async {
    for (var i = 0; i < rounds; i++) {
      await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 30)));
      await t.pump(const Duration(milliseconds: 100));
    }
  }

  const routes = [
    '/today', '/customers', '/customers/c-1001', '/customers/c-1001/address-history', '/customers/c-1010/pin',
    '/collect', '/collect/c-1001', '/khata', '/khata/sheet', '/khata/sheet/sm-01', '/khata/arrears', '/khata/planner',
    '/khata/statement/c-1001', '/route', '/map', '/promises', '/promises/history/c-1001', '/visit/c-1001',
    '/attendance', '/attendance/calendar', '/attendance/month', '/attendance/leave', '/attendance/leave/new',
    '/today-work', '/notices', '/notifications', '/alerts', '/performance', '/me', '/settings', '/sync',
    '/location/battery-guide', '/change-password',
  ];

  for (final (lang, scale) in [('bn', 1.0), ('bn', 1.3), ('en', 1.3)]) {
    testWidgets('every officer page opens ($lang, font scale $scale)', (t) async {
      final h = Harness();
      await t.runAsync(() async {
        await h.signIn();
        if (lang != 'bn') await h.read(uiPrefsProvider.notifier).update(const UiPrefs(language: 'en'));
        await h.read(attendanceServiceProvider).record(AttendanceEventType.workIn, fix: await h.read(locationEngineProvider).currentFix(), selfie: testJpeg());
      });
      t.view.physicalSize = const Size(360, 780) * 2;
      t.view.devicePixelRatio = 2;
      t.platformDispatcher.textScaleFactorTestValue = scale;
      addTearDown(t.view.reset);
      addTearDown(t.platformDispatcher.clearTextScaleFactorTestValue);
      await t.pumpWidget(UncontrolledProviderScope(container: h.container, child: const FieldApp(watchConnectivity: false)));
      await settle(t);
      final problems = <String>[];
      final details = <String>[];
      final prior = FlutterError.onError;
      FlutterError.onError = (d) {
        details.add(d.toString().split('\n').where((l) => l.contains('file:///')).take(2).join(' | '));
        prior?.call(d);
      };
      addTearDown(() => FlutterError.onError = prior);
      for (final r in routes) {
        h.read(routerProvider).go('/today');
        await settle(t, rounds: 2);
        unawaited(h.read(routerProvider).push(r));
        await settle(t);
        final e = t.takeException();
        if (e != null) {
          final lines = e.toString().split('\n');
          problems.add('$r: ${lines.first} ${lines.where((l) => l.contains('lib/')).take(1).join()}'.trim());
        }
        if (find.byType(NotFoundScreen).evaluate().isNotEmpty) problems.add('$r: not found');
        if (find.byType(ErrorWidget).evaluate().isNotEmpty) problems.add('$r: error box');
      }
      expect(problems, isEmpty, reason: details.join('\n'));
      await t.pumpWidget(const SizedBox.shrink());
      h.container.dispose();
      await t.pump(const Duration(milliseconds: 50));
    });
  }
}
