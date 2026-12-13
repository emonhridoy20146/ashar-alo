@Tags(['screenshots'])
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'shot_helpers.dart';

/// The Ledger tab and its books (FR-MF-320, 322…324). Regenerate: `flutter test --tags screenshots --update-goldens`.
void main() {
  setUpAll(loadShotFonts);

  const tall = Size(412, 1500);
  testWidgets('khata bn light', (t) async => takeShot(t, await readyShot(t, size: tall), 'khata/khata-bn-light', go: '/khata'));
  testWidgets('khata en dark', (t) async => takeShot(t, await readyShot(t, size: tall, lang: 'en', dark: true), 'khata/khata-en-dark', go: '/khata'));
  testWidgets('sheet bn light', (t) async => takeShot(t, await readyShot(t), 'khata/sheet-bn-light', go: '/khata/sheet'));
  testWidgets('samity sheet bn light', (t) async => takeShot(t, await readyShot(t), 'khata/samity-bn-light', go: '/khata/sheet/-'));
  testWidgets('samity sheet 360 scale 1.3', (t) async => takeShot(t, await readyShot(t, size: const Size(360, 780), textScale: 1.3), 'khata/samity-bn-360-scale130', go: '/khata/sheet/-'));
  testWidgets('arrears bn light', (t) async => takeShot(t, await readyShot(t), 'khata/arrears-bn-light', go: '/khata/arrears'));
  testWidgets('arrears en dark', (t) async => takeShot(t, await readyShot(t, lang: 'en', dark: true), 'khata/arrears-en-dark', go: '/khata/arrears'));
  testWidgets('planner bn light', (t) async {
    final h = await readyShot(t, size: tall);
    await takeShot(t, h, 'khata/planner-bn-light', go: '/khata/planner', then: () async {
      await t.enterText(find.byKey(const Key('planner-amount')), '50000');
      await t.enterText(find.byKey(const Key('planner-count')), '12');
    });
  });
  testWidgets('statement bn light', (t) async => takeShot(t, await readyShot(t, size: const Size(412, 1600)), 'khata/statement-bn-light', go: '/khata/statement/c-1001'));
  testWidgets('statement en dark', (t) async => takeShot(t, await readyShot(t, size: const Size(412, 1600), lang: 'en', dark: true), 'khata/statement-en-dark', go: '/khata/statement/c-1001'));
}
