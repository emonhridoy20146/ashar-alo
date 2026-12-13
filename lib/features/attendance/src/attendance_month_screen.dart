import 'package:ashar_alo/core/theme/alo_icons.dart';
import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/providers.dart';
import '../../../core/settings/ui_prefs.dart';
import '../../../core/theme/status_colors.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/ui/common.dart';
import '../../../core/ui/refreshable.dart';
import '../../../l10n/app_localizations.dart';
import '../../../core/ui/paper.dart';
import 'attendance_data.dart';
import 'attendance_domain.dart';
import 'late_widgets.dart';
import 'override_widgets.dart';

/// My month (FR-M-087, contract 1.55.0): the month's days with their late and half-day marks and the late
/// summary. The days come from this phone's database (synced days), so the screen works offline; the summary
/// is fetched from GET /attendance/me/month when online and cached. A user who gives no attendance sees nothing.
class AttendanceMonthScreen extends ConsumerStatefulWidget {
  const AttendanceMonthScreen({super.key, this.month, this.day});

  /// `YYYY-MM`; the current Dhaka month when null.
  final String? month;

  /// `YYYY-MM-DD` to open (FR-M-093: a tapped "attendance changed" notification): its month is shown, the day is
  /// scrolled into view and marked.
  final String? day;

  @override
  ConsumerState<AttendanceMonthScreen> createState() => _AttendanceMonthScreenState();
}

class _AttendanceMonthScreenState extends ConsumerState<AttendanceMonthScreen> {
  late String _month = widget.month ?? widget.day?.substring(0, 7) ?? ref.read(clockProvider).businessDate().substring(0, 7);
  final _dayKey = GlobalKey();
  bool _scrolled = false;

  void _scrollToDay() {
    if (_scrolled) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final c = _dayKey.currentContext;
      if (c == null || !mounted) return;
      _scrolled = true;
      unawaited(Scrollable.ensureVisible(c, alignment: 0.3));
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final f = ref.watch(fmtProvider);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    // The head of the page: "my month" as the kicker, the month as the title, the two arrows beside it.
    Widget head({bool arrows = true, String? current}) => PageHead(
          kicker: l.attMonthTitle,
          title: f.month(_month),
          trailing: !arrows
              ? null
              : Row(mainAxisSize: MainAxisSize.min, children: [
                  IconButton(
                    key: const Key('month-prev'),
                    tooltip: l.monthPrev,
                    onPressed: () => setState(() => _month = shiftMonth(_month, -1)),
                    icon: const Icon(AloIcons.chevron_left_rounded),
                  ),
                  IconButton(
                    key: const Key('month-next'),
                    tooltip: l.monthNext,
                    onPressed: _month.compareTo(current!) >= 0 ? null : () => setState(() => _month = shiftMonth(_month, 1)),
                    icon: const Icon(AloIcons.chevron_right_rounded),
                  ),
                ]),
        );
    if (!ref.watch(attendanceShownProvider)) {
      return Scaffold(
        appBar: paperAppBar(context),
        body: ListView(children: [
          head(arrows: false),
          Padding(padding: const EdgeInsets.symmetric(horizontal: Space.screen), child: InfoBanner(icon: AloIcons.info_rounded, tone: BannerTone.info, text: l.attNotRequired)),
        ]),
      );
    }
    final today = ref.watch(clockProvider).businessDate();
    final current = today.substring(0, 7);
    // The fetch runs while the screen shows this month; what it stores reaches the screen through the database.
    ref.watch(attendanceMonthRefreshProvider(_month));
    final view = ref.watch(attendanceMonthProvider(_month));
    if (widget.day != null && view != null && view.days.any((d) => d.date == widget.day)) _scrollToDay();
    // FR-M-093 (owner request 2026-12-03): the day a tapped "attendance changed" push opened, in one sentence, pinned
    // above the list so scrolling to the day never hides it.
    final opened = widget.day == null ? null : view?.days.where((d) => d.date == widget.day).firstOrNull?.override;
    const side = EdgeInsets.symmetric(horizontal: Space.screen);

    return Scaffold(
      appBar: paperAppBar(context),
      body: Column(children: [
        if (opened != null)
          Padding(padding: const EdgeInsets.fromLTRB(Space.screen, 0, Space.screen, Space.s12), child: OverrideSentence(date: widget.day!, change: opened)),
        Expanded(
          child: PullToRefresh(
            onRefresh: () => ref.refresh(attendanceMonthRefreshProvider(_month).future),
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.only(bottom: Space.s32),
              children: [
                head(current: current),
                if (view == null)
                  const LedgerSkeleton(rows: 5)
                else if (!view.exempt) ...[
                  Padding(padding: side, child: LateSummaryCard(view: view)),
                  // FR-M-093: present days as the server counts them (`countedPresent`, admin overrides included).
                  Padding(
                    padding: side.copyWith(top: Space.s12),
                    child: Row(children: [
                      Icon(AloIcons.event_available_rounded, size: 20, color: context.semanticColors.success.fg),
                      const SizedBox(width: Space.s8),
                      Expanded(child: Text(l.attMonthPresent(f.dec(view.presentDays)), key: const Key('month-present'), style: t.titleMedium)),
                    ]),
                  ),
                  if (view.fromServer && view.fetchedAt != null && ref.watch(attendanceMonthRefreshProvider(_month)).value == false)
                    Padding(
                      padding: side.copyWith(top: Space.s4),
                      child: Text(l.monthSavedAt(f.dateTime(view.fetchedAt!)), style: t.bodySmall!.copyWith(color: cs.onSurfaceVariant)),
                    ),
                  const SizedBox(height: Space.s12),
                  if (view.days.isEmpty)
                    EmptyState(icon: AloIcons.event_busy_rounded, title: l.monthNoDays, body: '')
                  else ...[
                    Padding(padding: side, child: Container(height: 1, color: cs.outlineVariant)),
                    // Ledger rows on the paper, newest first; today carries the lamp tint.
                    Column(children: [
                      for (var i = 0; i < view.days.length; i++) ...[
                        if (i > 0) rowRule,
                        MonthDayTile(
                          key: view.days[i].date == widget.day ? _dayKey : null,
                          day: view.days[i],
                          makesAbsent: view.summary.absenceDates.contains(view.days[i].date),
                          selected: view.days[i].date == widget.day,
                          today: view.days[i].date == today,
                        ),
                      ],
                    ]),
                  ],
                ],
              ],
            ),
          ),
        ),
      ]),
    );
  }
}

/// One day of the month: date, in / out, and its late mark (small / big, half duty). [makesAbsent]: this small
/// late completes a group that counts as one absent day.
class MonthDayTile extends ConsumerWidget {
  const MonthDayTile({super.key, required this.day, this.makesAbsent = false, this.selected = false, this.today = false});
  final MonthDay day;
  final bool makesAbsent;

  /// The day a tapped notification opened (FR-M-093).
  final bool selected;

  /// Today's row carries the lamp tint (design guide §2.1).
  final bool today;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final f = ref.watch(fmtProvider);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final r = day.row;
    final late = day.kind != LateKind.none && r.lateMin > 0;
    final tone = late ? lateTone(context, day.kind) : null;
    final times = [
      if (r.firstIn != null) l.meInToday(f.time(r.firstIn!)),
      if (r.lastOut != null) l.attHubOut(f.time(r.lastOut!)),
    ].join(' · ');
    final override = day.override;
    final stamp = day.halfDay
        ? (AloIcons.timelapse_rounded, AppStatus.overdue)
        : late
            ? (AloIcons.schedule_rounded, day.kind == LateKind.big ? AppStatus.overdue : AppStatus.dueToday)
            : r.firstIn == null
                ? (AloIcons.event_busy_rounded, AppStatus.pending)
                : (AloIcons.event_available_rounded, AppStatus.paid);
    return Container(
      color: selected ? cs.secondaryContainer : (today ? Lamp.tintOf(Theme.of(context).brightness) : null),
      constraints: const BoxConstraints(minHeight: Sizes.row2),
      child: Padding(
        key: Key('month-day-${day.date}'),
        padding: const EdgeInsets.symmetric(horizontal: Space.screen, vertical: Space.s12),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(f.date(day.date, withYear: false), style: t.bodyLarge!.copyWith(fontWeight: FontWeight.w600)),
                Text(times.isEmpty ? l.attHubStatusNotStarted : times, style: t.bodyMedium!.copyWith(color: cs.onSurfaceVariant)),
              ]),
            ),
            const SizedBox(width: Space.s12),
            // The day's state as a mark in its own column; the words are in the row.
            Padding(
              padding: const EdgeInsets.only(top: Space.s2),
              child: Icon(stamp.$1, size: 22, color: context.statusColors.of(stamp.$2).fg),
            ),
          ]),
          if (late) ...[
            const SizedBox(height: Space.s8),
            Wrap(spacing: Space.s8, runSpacing: Space.s4, crossAxisAlignment: WrapCrossAlignment.center, children: [
              LateBadge(kind: day.kind),
              Text(lateText(l, f, lateMin: r.lateMin, kind: day.kind), style: t.bodyMedium!.copyWith(color: tone!.fg, fontWeight: FontWeight.w600)),
            ]),
          ],
          if (makesAbsent) ...[
            const SizedBox(height: Space.s4),
            Text(l.lateMakesAbsent, key: const Key('late-makes-absent'), style: t.bodyMedium!.copyWith(color: context.danger, fontWeight: FontWeight.w600)),
          ],
          if (override != null) ...[
            const SizedBox(height: Space.s8),
            OverrideNote(change: override),
          ],
        ]),
      ),
    );
  }
}

extension on BuildContext {
  Color get danger => lateTone(this, LateKind.big).fg;
}
