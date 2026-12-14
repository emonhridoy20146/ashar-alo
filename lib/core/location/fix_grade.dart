import 'package:ashar_alo/core/theme/alo_icons.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';
import '../settings/ui_prefs.dart';
import '../theme/status_colors.dart';
import '../ui/status_badge.dart';

/// How good a GPS fix is (FR-MF-176, owner 2026-12-13): only a mark for the staff member. A poor fix never blocks
/// a collection, an attendance event or any save; those flows keep their own rules.
enum FixGrade { good, fair, poor }

/// A fix within this many metres is good.
const fixGoodMaxM = 30.0;

/// A fix within this many metres (and over [fixGoodMaxM]) is fair; beyond it, poor.
const fixFairMaxM = 100.0;

/// Pure rule (unit-tested): good ≤ 30 m, fair ≤ 100 m, poor > 100 m. An unknown or broken accuracy (NaN,
/// negative) counts as poor, never as good.
FixGrade gradeFix(double accuracyM) {
  if (accuracyM.isNaN || accuracyM < 0) return FixGrade.poor;
  if (accuracyM <= fixGoodMaxM) return FixGrade.good;
  if (accuracyM <= fixFairMaxM) return FixGrade.fair;
  return FixGrade.poor;
}

/// The mark for a fix: icon + grade + "±N মি" / "±N m" (never colour alone, design guide §6).
class FixGradeBadge extends ConsumerWidget {
  const FixGradeBadge({super.key, required this.accuracyM});
  final double accuracyM;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final grade = gradeFix(accuracyM);
    final metres = accuracyM.isFinite && accuracyM >= 0 ? accuracyM.round() : 0;
    final word = switch (grade) {
      FixGrade.good => l.fixGradeGood,
      FixGrade.fair => l.fixGradeFair,
      FixGrade.poor => l.fixGradePoor,
    };
    final label = '$word · ${l.fixAccuracyMetres(ref.watch(fmtProvider).num(metres))}';
    return Semantics(
      label: l.fixGradeSemantics(label),
      excludeSemantics: true,
      child: StatusPill(
        key: Key('fix-grade-${grade.name}'),
        icon: switch (grade) {
          FixGrade.good => AloIcons.gps_fixed_rounded,
          FixGrade.fair => AloIcons.my_location_rounded,
          FixGrade.poor => AloIcons.warning_amber_rounded,
        },
        label: label,
        status: switch (grade) {
          FixGrade.good => AppStatus.paid,
          FixGrade.fair => AppStatus.dueToday,
          FixGrade.poor => AppStatus.overdue,
        },
      ),
    );
  }
}
