@Tags(['screenshots'])
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ashar_alo/core/providers.dart';

import '../flows/helpers.dart';
import 'shot_helpers.dart';

/// The office section (FR-MF-307, ADR-MF-011) as a branch manager sees it: the hub and its five lists, in bn / en,
/// light / dark and at text scale 1.3, plus the offline answer. Replaces the Howlader admin shots (dashboard, live,
/// attendance board, payroll, targets…) whose screens this app never had; those goldens drew a "page not found".
/// Regenerate: `flutter test --tags screenshots --update-goldens`.
Future<void> asOffice(Harness h) async {
  h.api.extraPermissions.addAll(['mf.report.view', 'mf.location.view', 'mf.inbox.view', 'mf.pin.approve', 'mf.collection.resolve']);
  // The demo branch manager's office answers (as the demo login 01712345679 gets them), e.g. GET /mf/collections.
  h.api.admin.enabled = true;
  await h.read(syncEngineProvider).syncNow();
}

void main() {
  setUpAll(loadShotFonts);

  Future<void> shot(WidgetTester t, String name, String route, {bool dark = false, String lang = 'bn', double textScale = 1.0, double height = 892, double width = 412}) async {
    final h = await readyShot(t, size: Size(width, height), dark: dark, lang: lang, textScale: textScale, workIn: false, collect: false, setup: asOffice);
    await takeShot(t, h, name, go: route);
  }

  for (final (name, route) in [('hub', '/admin'), ('inbox', '/admin/inbox'), ('on-duty', '/admin/on-duty'), ('broken', '/admin/broken-promises'), ('pins', '/admin/pins'), ('conflicts', '/admin/conflicts'), ('on-duty-map', '/admin/on-duty/map'), ('collections', '/admin/collections')]) {
    testWidgets('office $name bn light', (t) => shot(t, 'admin/$name-bn-light', route));
    testWidgets('office $name en dark', (t) => shot(t, 'admin/$name-en-dark', route, lang: 'en', dark: true));
    testWidgets('office $name bn 360 text 1.3', (t) => shot(t, 'admin/$name-bn-360-scale130', route, textScale: 1.3, width: 360, height: 1200));
  }

  testWidgets('office hub offline bn light', (t) async {
    final h = await readyShot(t, workIn: false, collect: false, setup: (h) async {
      await asOffice(h);
      h.api.offline = true;
    });
    await takeShot(t, h, 'admin/hub-offline-bn-light', go: '/admin');
  });

  // A link with no page (manager audit 2026-12-14: the broken-promises shots drew go_router's English
  // "Page Not Found" because of a mistyped route): the app's own Bangla page with the way home.
  testWidgets('page not found bn light', (t) => shot(t, 'admin/not-found-bn-light', '/admin/no-such-list'));
}
