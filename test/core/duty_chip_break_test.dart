import 'package:ashar_alo/core/ui/chips.dart';
import 'package:ashar_alo/l10n/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// FR-MF-170 (owner 2026-12-13): while a break pauses location the duty chip says so, in both languages.
void main() {
  Future<void> pump(WidgetTester t, {required String lang, required bool paused}) async {
    await t.pumpWidget(MaterialApp(
      locale: Locale(lang),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [AppLocalizations.delegate, ...GlobalMaterialLocalizations.delegates],
      home: Scaffold(body: Center(child: DutyChip(state: DutyState.onBreak, locationOffOnBreak: paused))),
    ));
    await t.pump();
  }

  testWidgets('on a paused break: "বিরতি — লোকেশন বন্ধ" / "Break — location off"; otherwise the plain break label', (t) async {
    await pump(t, lang: 'bn', paused: true);
    expect(find.text('বিরতি — লোকেশন বন্ধ'), findsOneWidget);
    await pump(t, lang: 'en', paused: true);
    expect(find.text('Break — location off'), findsOneWidget);
    await pump(t, lang: 'en', paused: false);
    expect(find.text('On break'), findsOneWidget);
  });
}
