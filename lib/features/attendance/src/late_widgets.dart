import 'package:ashar_alo/core/theme/alo_icons.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/providers.dart' show serverSettingsProvider;
import '../../../core/settings/duty_settings.dart';
import '../../../core/settings/ui_prefs.dart';
import '../../../core/theme/status_colors.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/ui/status_badge.dart';
import '../../../l10n/app_localizations.dart';
import 'attendance_data.dart';
import 'attendance_domain.dart';

/// Small and big late on screen (FR-M-087, contract 1.55.0, field-api FR-ATT-015).

/// "আজ ২ ঘণ্টা ১০ মিনিট late · অর্ধেক duty" / "১৮ মিনিট late". [today] adds "today".
String lateText(AppLocalizations l, Fmt f, {required int lateMin, required LateKind kind, bool today = false}) {
  final time = f.minutesLong(lateMin);
  final half = kind == LateKind.big;
  if (today) return half ? l.lateTodayHalf(time) : l.lateToday(time);
  return half ? l.lateDayHalf(time) : l.lateDay(time);
}

/// Colours of a late kind: small is amber, big (a half duty day) is red.
StatusStyle lateTone(BuildContext context, LateKind kind) =>
    kind == LateKind.big ? context.semanticColors.danger : context.semanticColors.warning;

/// The "ছোট late" / "বড় late" badge. Words, not only colour.
class LateBadge extends StatelessWidget {
  const LateBadge({super.key, required this.kind});
  final LateKind kind;

  @override
  Widget build(BuildContext context) {
    if (kind == LateKind.none) return const SizedBox.shrink();
    final l = AppLocalizations.of(context);
    return KeyedSubtree(
      key: Key('late-badge-${kind.wire}'),
      child: StatusPill(
        icon: kind == LateKind.big ? AloIcons.timelapse_rounded : AloIcons.schedule_rounded,
        label: kind == LateKind.big ? l.lateBig : l.lateSmall,
        status: kind == LateKind.big ? AppStatus.overdue : AppStatus.dueToday,
      ),
    );
  }
}

/// Today's late in one line with its badge; nothing when on time. One TalkBack label for the whole line.
class LateTodayLine extends ConsumerWidget {
  const LateTodayLine({super.key, required this.day});
  final AttendanceDay day;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (day.lateKind == LateKind.none || day.lateMin <= 0) return const SizedBox.shrink();
    final l = AppLocalizations.of(context);
    final f = ref.watch(fmtProvider);
    final tone = lateTone(context, day.lateKind);
    final text = lateText(l, f, lateMin: day.lateMin, kind: day.lateKind, today: true);
    final badge = day.lateKind == LateKind.big ? l.lateBig : l.lateSmall;
    return Semantics(
      container: true,
      label: '$badge. $text',
      excludeSemantics: true,
      child: Wrap(
        key: const Key('late-today'),
        spacing: Space.s8,
        runSpacing: Space.s4,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Row(mainAxisSize: MainAxisSize.min, children: [
            Icon(AloIcons.schedule_rounded, size: 18, color: tone.fg),
            const SizedBox(width: Space.s4),
            Flexible(child: Text(text, style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: tone.fg, fontWeight: FontWeight.w600))),
          ]),
          LateBadge(kind: day.lateKind),
        ],
      ),
    );
  }
}

/// The rule in one line, from the rules in force (never hard-coded numbers):
/// "১৫ মিনিট পর্যন্ত late নয় · ২ ঘণ্টার কম late: প্রতি ৩টিতে ১ দিন অনুপস্থিত · ২ ঘণ্টা বা বেশি late: …".
String lateRuleLine(AppLocalizations l, Fmt f, LateRules r, {required int graceMin}) {
  final big = f.minutesLong(r.bigLateAfterMin);
  final n = f.num(r.smallLatesPerAbsent);
  return [
    l.lateRuleGrace(f.minutesLong(graceMin)),
    if (r.bigLateIsHalfDay) ...[
      r.smallLatesPerAbsent > 0 ? l.lateRuleSmall(big, n) : l.lateRuleSmallOff(big),
      l.lateRuleBig(big),
    ] else
      r.smallLatesPerAbsent > 0 ? l.lateRuleAll(n) : l.lateRuleAllOff,
    l.lateRuleReset,
  ].join(' · ');
}

/// "ছোট late ২/৩ · বড় late ১/২ · কাটা যাবে ১.৫ দিন": lates towards the next absent day and the days the month
/// deducts so far.
String lateSummaryLine(AppLocalizations l, Fmt f, LateMonthSummary s, LateRules r) {
  final small = s.smallProgress(r);
  final big = s.bigProgress(r);
  return [
    small == null ? l.lateSmallCount(f.num(s.smallLateCount)) : l.lateSmallProgress(f.num(small), f.num(r.smallLatesPerAbsent)),
    if (big != null) l.lateBigProgress(f.num(big), f.num(r.bigLatesPerAbsent!)),
    l.lateDeduct(f.dec(s.lateDeductionDays)),
  ].join(' · ');
}

/// The month's late summary card. [onTap] opens the month screen (on the attendance hub).
class LateSummaryCard extends ConsumerWidget {
  const LateSummaryCard({super.key, required this.view, this.onTap});
  final MonthView view;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final f = ref.watch(fmtProvider);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final s = view.summary;
    final grace = DutySettings.of(ref.watch(serverSettingsProvider)).lateGraceMin;
    final deducted = s.lateDeductionDays > 0;
    final tone = deducted ? context.semanticColors.danger : (s.anyLate ? context.semanticColors.warning : context.semanticColors.success);
    final headline = s.anyLate ? lateSummaryLine(l, f, s, view.rules) : l.lateNoneThisMonth;
    // A ruled block on the paper: an ink rule above, a hairline below, no tinted tile. The tone is carried by
    // the icon and the words of the headline.
    final card = Container(
      key: const Key('late-summary'),
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: Space.s12),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: cs.onSurface, width: 1.5), bottom: BorderSide(color: cs.outlineVariant)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Icon(deducted ? AloIcons.warning_amber_rounded : AloIcons.schedule_rounded, size: 20, color: tone.fg),
            const SizedBox(width: Space.s8),
            Expanded(child: Text('${l.lateSummaryTitle} · ${f.month(view.month)}', style: t.labelLarge!.copyWith(color: cs.onSurfaceVariant))),
            if (onTap != null) Icon(AloIcons.chevron_right_rounded, size: 20, color: cs.onSurfaceVariant),
          ]),
          const SizedBox(height: Space.s4),
          Text(headline, style: t.titleMedium!.copyWith(color: tone.fg)),
          if (s.anyLate) ...[
            const SizedBox(height: Space.s2),
            Text(l.lateTotals(f.num(s.smallLateCount), f.num(s.bigLateCount)), style: t.bodyMedium!.copyWith(color: cs.onSurfaceVariant)),
          ],
          const SizedBox(height: Space.s8),
          Text(lateRuleLine(l, f, view.rules, graceMin: grace), key: const Key('late-rule'), style: t.bodyMedium!.copyWith(color: cs.onSurface)),
          if (!view.fromServer) ...[
            const SizedBox(height: Space.s8),
            Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Icon(AloIcons.cloud_off_rounded, size: 18, color: cs.onSurfaceVariant),
              const SizedBox(width: Space.s4),
              Expanded(child: Text(l.monthEstimate, style: t.bodySmall!.copyWith(color: cs.onSurfaceVariant))),
            ]),
          ],
        ],
      ),
    );
    if (onTap == null) return Semantics(container: true, child: card);
    return Semantics(
      button: true,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          child: ConstrainedBox(constraints: const BoxConstraints(minHeight: Sizes.minTarget), child: card),
        ),
      ),
    );
  }
}

/// One month's late summary for screens of other features (My performance): the same card, numbers and rule as
/// the attendance screen, so staff never see two late rules (FR-M-087). Fetches the month when online (cached),
/// estimates from the synced days offline; nothing for a user exempt from attendance or a month without a late.
/// Tap opens My month on that month.
class MonthLateCard extends ConsumerWidget {
  const MonthLateCard({super.key, required this.month});

  /// `YYYY-MM`.
  final String month;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!ref.watch(attendanceShownProvider)) return const SizedBox.shrink();
    ref.watch(attendanceMonthRefreshProvider(month));
    final view = ref.watch(attendanceMonthProvider(month));
    if (view == null || view.exempt || !view.summary.anyLate) return const SizedBox.shrink();
    return LateSummaryCard(view: view, onTap: () => GoRouter.of(context).push('/attendance/month?month=$month'));
  }
}
