import 'package:ashar_alo/core/location/fix_grade.dart';
import 'package:ashar_alo/core/format/digits.dart';
import 'package:ashar_alo/core/settings/ui_prefs.dart';
import 'package:ashar_alo/core/theme/alo_icons.dart';
import 'package:ashar_alo/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// FR-MF-176 (owner 2026-12-13): every fix is graded good ≤ 30 m, fair ≤ 100 m, poor > 100 m.
void main() {
  group('gradeFix', () {
    test('good up to and including 30 m', () {
      expect(gradeFix(0), FixGrade.good);
      expect(gradeFix(12), FixGrade.good);
      expect(gradeFix(30), FixGrade.good);
    });
    test('fair just over 30 m up to and including 100 m', () {
      expect(gradeFix(30.01), FixGrade.fair);
      expect(gradeFix(31), FixGrade.fair);
      expect(gradeFix(100), FixGrade.fair);
    });
    test('poor over 100 m', () {
      expect(gradeFix(100.01), FixGrade.poor);
      expect(gradeFix(101), FixGrade.poor);
      expect(gradeFix(5000), FixGrade.poor);
    });
    test('a broken accuracy is never good', () {
      expect(gradeFix(double.nan), FixGrade.poor);
      expect(gradeFix(-1), FixGrade.poor);
      expect(gradeFix(double.infinity), FixGrade.poor);
    });
  });

  group('FixGradeBadge', () {
    Future<void> pump(WidgetTester t, double acc, {String lang = 'bn', DigitStyle digits = DigitStyle.latin}) async {
      await t.pumpWidget(ProviderScope(
        overrides: [fmtProvider.overrideWithValue(Fmt(lang, digits))],
        child: MaterialApp(
          locale: Locale(lang),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: const [AppLocalizations.delegate, ...GlobalMaterialLocalizations.delegates],
          home: Scaffold(body: Center(child: FixGradeBadge(accuracyM: acc))),
        ),
      ));
      await t.pump();
    }

    testWidgets('icon + word + ± metres in Bangla and English (never colour alone)', (t) async {
      await pump(t, 12.4);
      expect(find.text('ভালো · ±12 মি'), findsOneWidget);
      expect(find.byIcon(AloIcons.gps_fixed_rounded), findsOneWidget);
      await pump(t, 64, lang: 'en');
      expect(find.text('Fair · ±64 m'), findsOneWidget);
      expect(find.byIcon(AloIcons.my_location_rounded), findsOneWidget);
      await pump(t, 250, lang: 'en');
      expect(find.text('Poor · ±250 m'), findsOneWidget);
      expect(find.byIcon(AloIcons.warning_amber_rounded), findsOneWidget);
      await pump(t, 250, digits: DigitStyle.bangla);
      expect(find.text('দুর্বল · ±২৫০ মি'), findsOneWidget);
    });
  });
}
