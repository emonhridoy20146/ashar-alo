import 'dart:async';

import 'package:ashar_alo/app/app.dart';
import 'package:ashar_alo/app/router.dart';
import 'package:ashar_alo/core/api/fake/fake_field_api.dart';
import 'package:ashar_alo/core/providers.dart';
import 'package:ashar_alo/core/settings/ui_prefs.dart';
import 'package:ashar_alo/features/attendance/attendance.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

/// Manager / office audit (2026-12-14): signed in as the demo branch manager, every office page and every field page
/// a manager can reach opens on the demo data — no crash, no error box, no layout overflow, no "page not found", no
/// "not allowed" on a list the manager holds — on a 360 dp phone in bn at font scale 1.0 and 1.3 and in en at 1.3.
void main() {
  Future<void> settle(WidgetTester t, {int rounds = 8}) async {
    for (var i = 0; i < rounds; i++) {
      await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 30)));
      await t.pump(const Duration(milliseconds: 100));
    }
  }

  const office = [
    '/admin', '/admin/inbox', '/admin/on-duty', '/admin/on-duty/map', '/admin/broken-promises', '/admin/pins',
    '/admin/conflicts', '/admin/collections',
  ];
  const field = [
    '/today', '/customers', '/customers/c-1001', '/customers/c-1013', '/khata', '/khata/sheet', '/khata/arrears',
    '/khata/statement/c-1001', '/route', '/map', '/promises', '/attendance', '/attendance/calendar', '/notices',
    '/notifications', '/performance', '/me', '/settings', '/sync',
  ];

  for (final (lang, scale) in [('bn', 1.0), ('bn', 1.3), ('en', 1.3)]) {
    testWidgets('every manager page opens ($lang, font scale $scale)', (t) async {
      final h = Harness();
      await t.runAsync(() async {
        await h.signIn(phone: FakeFieldApi.demoManagerPhone);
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
      final notAllowed = lang == 'en' ? 'You are not allowed to see or do this.' : 'এটি দেখার বা করার অনুমতি আপনার নেই।';
      for (final r in [...office, ...field]) {
        h.read(routerProvider).go('/today');
        await settle(t, rounds: 2);
        unawaited(h.read(routerProvider).push(r));
        await settle(t);
        final e = t.takeException();
        if (e != null) problems.add('$r: ${e.toString().split('\n').first}');
        if (find.byType(NotFoundScreen).evaluate().isNotEmpty) problems.add('$r: not found');
        if (find.byType(ErrorWidget).evaluate().isNotEmpty) problems.add('$r: error box');
        if (office.contains(r) && find.text(notAllowed).evaluate().isNotEmpty) problems.add('$r: not allowed for the manager');
      }
      expect(problems, isEmpty, reason: details.join('\n'));
      await t.pumpWidget(const SizedBox.shrink());
      h.container.dispose();
      await t.pump(const Duration(milliseconds: 50));
    });
  }
}
