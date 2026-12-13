import 'package:ashar_alo/core/theme/alo_icons.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/db/app_database.dart';
import '../../../core/location/tracking/break_policy.dart';
import '../../../core/providers.dart';
import '../../../core/settings/ui_prefs.dart';
import '../../../core/time/clock.dart';
import '../../../core/settings/duty_settings.dart';
import '../../../core/theme/status_colors.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/ui/common.dart';
import '../../../core/ui/status_badge.dart';
import '../../../core/ui/refreshable.dart';
import '../../../l10n/app_localizations.dart';
import '../../../core/ui/paper.dart';
import 'attendance_data.dart';
import 'attendance_domain.dart';
import 'attendance_widgets.dart' show recordAttendance;
import 'late_widgets.dart';
import 'override_widgets.dart';

/// Attendance hub: today's duty header with action buttons, plus full history
/// of past days. Navigates to WorkInScreen / WorkOutScreen for the actual
/// selfie + GPS step (the existing flow is unchanged).
class AttendanceHubScreen extends ConsumerStatefulWidget {
  const AttendanceHubScreen({super.key});
  @override
  ConsumerState<AttendanceHubScreen> createState() => _AttendanceHubState();
}

class _AttendanceHubState extends ConsumerState<AttendanceHubScreen> with WidgetsBindingObserver {
  bool _gpsOn = true;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _checkGps();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _checkGps();
  }

  Future<void> _checkGps() async {
    final on = await Geolocator.isLocationServiceEnabled();
    if (mounted && on != _gpsOn) setState(() => _gpsOn = on);
  }

  Future<void> _doBreak(AttendanceEventType type) async {
    setState(() => _busy = true);
    await recordAttendance(context, ref, type);
    if (mounted) setState(() => _busy = false);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final f = ref.watch(fmtProvider);
    final businessDate = ref.watch(clockProvider).businessDate();
    if (!ref.watch(attendanceRequiredProvider)) {
      // FR-M-070: a user who gives no attendance (super admin) never sees the work-in button, even by a link.
      return Scaffold(
        appBar: paperAppBar(context),
        body: ListView(children: [
          PageHead(kicker: f.date(businessDate, withYear: true), title: l.attHubTitle),
          Padding(padding: const EdgeInsets.symmetric(horizontal: Space.screen), child: InfoBanner(icon: AloIcons.info_rounded, tone: BannerTone.info, text: l.attNotRequired)),
        ]),
      );
    }
    ref.watch(minuteTickerProvider);
    final day = ref.watch(todayAttendanceProvider).value;
    final history = ref.watch(recentAttendanceDaysProvider).value ?? const <AttendanceDayRow>[];
    final now = ref.read(clockProvider).nowUtc();
    final settings = ref.watch(serverSettingsProvider);
    final duty = DutySettings.of(settings);

    final onDuty = day?.status == DayStatus.onDuty;
    final onBreak = day?.status == DayStatus.onBreak;
    final notStarted = day == null || day.status == DayStatus.notStarted;
    final ended = day?.status == DayStatus.offDuty;
    final isLate = (day?.lateMin ?? 0) > 0 && day?.lateKind != LateKind.none;
    // Break time inside the day's window (the Friday break) is not held against the limit.
    final overBreak = onBreak &&
        day != null &&
        duty.overBreakMin([for (final b in day.breaks) (start: b.start, end: b.end)], businessDate: businessDate, dhakaMidnightUtc: businessDayStartUtc(businessDate), now: now) > 0;

    // Small and big late per day; the small late days that complete a group count as an absent day
    // (FR-ATT-015, FR-M-087; the counts start again every month).
    final rules = ref.watch(lateRulesProvider);
    final kinds = {for (final r in history) r.businessDate: lateKindOf(wire: r.lateKind, lateMin: r.lateMin, rules: rules)};
    final lateRows = [for (final r in history) (date: r.businessDate, lateMin: r.lateMin, kind: kinds[r.businessDate]!)];
    final months = {for (final r in history) r.businessDate.substring(0, 7)};
    final absenceDates = {for (final m in months) ...LateMonthSummary.fromDays(lateRows, month: m, rules: rules).absenceDates};
    // FR-M-087: the month's summary is fetched while the hub is open (online); the card shows the cache or an
    // estimate from the synced days meanwhile.
    ref.watch(attendanceMonthRefreshProvider(businessDate.substring(0, 7)));
    final thisMonth = ref.watch(attendanceMonthProvider(businessDate.substring(0, 7)));

    const side = EdgeInsets.symmetric(horizontal: Space.screen);
    return Scaffold(
      appBar: paperAppBar(context),
      body: PullToRefresh(
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.only(bottom: Space.s32),
          children: [
            PageHead(kicker: f.date(businessDate, withYear: true), title: l.attHubTitle),
            Padding(
              padding: side,
              child: _Today(
                day: day,
                now: now,
                gpsOn: _gpsOn,
                busy: _busy,
                onBreak: onBreak,
                onDuty: onDuty,
                notStarted: notStarted,
                ended: ended,
                overBreak: overBreak,
                onDoBreak: _doBreak,
              ),
            ),
            // FR-M-093: an admin changed today's result: who, why, and the result, first under the header.
            if (day?.override != null) Padding(padding: side.copyWith(top: Space.s16), child: OverrideNote(change: day!.override!)),
            // FR-M-087: "আজ ২ ঘণ্টা ১০ মিনিট late · অর্ধেক duty" with the small / big badge, first under the header.
            if (isLate && day != null)
              Padding(padding: side.copyWith(top: Space.s16), child: MarginNote(tone: lateTone(context, day.lateKind), child: LateTodayLine(day: day))),
            SectionHeader(l.attHubHistory),
            // FR-M-087: this month's small / big late and the days deducted; opens my month.
            if (thisMonth != null && !thisMonth.exempt)
              Padding(padding: side.copyWith(bottom: Space.s4), child: LateSummaryCard(view: thisMonth, onTap: () => context.push('/attendance/month'))),
            if (history.isEmpty)
              EmptyState(icon: AloIcons.event_busy_rounded, title: l.attHubNoHistory, body: '')
            else
              // Ledger rows on the paper, one per day, divided by hairlines.
              Column(children: [
                for (var i = 0; i < history.length; i++) ...[
                  if (i > 0) rowRule,
                  _AttendanceDayTile(
                    row: history[i],
                    kind: kinds[history[i].businessDate]!,
                    // This small late completes a group of the month that counts as one absent day.
                    absenceStreak: absenceDates.contains(history[i].businessDate),
                  ),
                ],
              ]),
          ],
        ),
      ),
    );
  }
}

/// Today on the paper: the state as a stamp, the day's times on a ruled figure strip, then the buttons.
class _Today extends ConsumerWidget {
  const _Today({
    required this.day,
    required this.now,
    required this.gpsOn,
    required this.busy,
    required this.onBreak,
    required this.onDuty,
    required this.notStarted,
    required this.ended,
    required this.overBreak,
    required this.onDoBreak,
  });
  final AttendanceDay? day;
  final DateTime now;
  final bool gpsOn, busy, onBreak, onDuty, notStarted, ended, overBreak;
  final Future<void> Function(AttendanceEventType) onDoBreak;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final f = ref.watch(fmtProvider);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final sem = context.semanticColors;
    final d = day;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: StatusPill(
            icon: onDuty ? AloIcons.work_rounded : (onBreak ? AloIcons.coffee_rounded : AloIcons.work_off_rounded),
            label: notStarted
                ? l.attHubStatusNotStarted
                : (ended
                    ? l.attHubStatusOffDuty
                    // FR-MF-170: a break pauses location unless the office keeps it on.
                    : (onBreak ? (breakPausesTracking(onBreak: true, settings: ref.watch(serverSettingsProvider)) ? l.dutyBreakLocationOff : l.attHubStatusOnBreak) : l.attHubStatusOnDuty)),
            status: onDuty ? AppStatus.paid : (onBreak ? AppStatus.dueToday : AppStatus.pending),
          ),
        ),
        if (d?.firstIn != null) ...[
          const SizedBox(height: Space.s12),
          FigureStrip(closed: true, figures: [
            Figure.text(label: l.dutyStartWork, value: f.time(d!.firstIn!)),
            Figure.text(label: l.dutyRowOut, value: d.lastOut == null ? l.dutyNotYet : f.time(d.lastOut!)),
            Figure.text(label: l.attHubWorkTime, value: f.duration(d.dutyTotal(now))),
          ]),
          if (d.breaks.isNotEmpty || overBreak) ...[
            const SizedBox(height: Space.s8),
            Row(children: [
              Icon(overBreak ? AloIcons.timer_off_rounded : AloIcons.coffee_rounded, size: 18, color: overBreak ? sem.warning.fg : cs.onSurfaceVariant),
              const SizedBox(width: Space.s8),
              Expanded(
                child: Text(
                  l.meBreakTotal(f.duration(d.breakTotal(now))),
                  style: t.bodyMedium!.copyWith(color: overBreak ? sem.warning.fg : cs.onSurfaceVariant, fontWeight: overBreak ? FontWeight.w600 : null),
                ),
              ),
            ]),
          ],
        ],
        const SizedBox(height: Space.s16),
        if (!gpsOn) ...[
          InfoBanner(
            icon: AloIcons.location_off_rounded,
            tone: BannerTone.danger,
            text: l.gpsStatusOff,
            trailing: TextButton(
              style: TextButton.styleFrom(foregroundColor: sem.danger.fg, minimumSize: const Size(Sizes.minTarget, Sizes.minTarget)),
              onPressed: Geolocator.openLocationSettings,
              child: Text(l.gpsTurnOn),
            ),
          ),
          const SizedBox(height: Space.s12),
        ],
        Row(children: [
          if (notStarted || ended)
            Expanded(
              child: FilledButton.icon(
                onPressed: gpsOn && !busy ? () => context.push('/attendance/work-in') : null,
                icon: const Icon(AloIcons.play_arrow_rounded),
                label: Text(l.dutyStartWork),
              ),
            ),
          if (onDuty || onBreak) ...[
            Expanded(
              child: OutlinedButton.icon(
                onPressed: (gpsOn && !busy) ? () => onDoBreak(onBreak ? AttendanceEventType.breakEnd : AttendanceEventType.breakStart) : null,
                icon: Icon(onBreak ? AloIcons.play_circle_rounded : AloIcons.coffee_rounded),
                label: Text(onBreak ? l.dutyEndBreak : l.dutyStartBreak),
              ),
            ),
            const SizedBox(width: Space.s8),
            Expanded(
              child: FilledButton.icon(
                style: FilledButton.styleFrom(backgroundColor: cs.error, foregroundColor: cs.onError),
                onPressed: (gpsOn && !busy && onDuty) ? () => context.push('/attendance/work-out') : null,
                icon: const Icon(AloIcons.stop_rounded),
                label: Text(l.dutyEndWork),
              ),
            ),
          ],
        ]),
        if (onBreak) ...[
          const SizedBox(height: Space.s12),
          InfoBanner(icon: AloIcons.info_outline_rounded, tone: BannerTone.warning, text: l.dutyEndBreakFirst),
        ],
      ],
    );
  }
}

class _AttendanceDayTile extends ConsumerWidget {
  const _AttendanceDayTile({required this.row, required this.kind, this.absenceStreak = false});
  final AttendanceDayRow row;
  final LateKind kind;
  final bool absenceStreak;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final f = ref.watch(fmtProvider);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final sem = context.semanticColors;
    final l = AppLocalizations.of(context);
    final notStarted = row.status == 'not_started';
    final late = row.lateMin > 0 && kind != LateKind.none;
    // FR-M-051: the server's marks of the day (contract 1.25.0). On a weekly off day or holiday every
    // worked minute is overtime, so that day says "worked on a day off" instead.
    final offDay = row.status == 'weekly_off' || row.status == 'holiday';
    final overtime = row.overtimeMin > 0;
    final overBreak = row.overBreakMin > 0;
    final worked = (row.firstIn != null && row.lastOut != null)
        ? row.lastOut!.difference(row.firstIn!) - Duration(minutes: row.breakMin)
        : null;

    // FR-M-093: the admin's override of the day.
    final override = DayOverride.decode(row.overrideJson);
    final overrideNote = override == null ? null : Padding(padding: const EdgeInsets.only(top: Space.s8), child: OverrideNote(change: override));

    final meta = t.bodyMedium!.copyWith(color: cs.onSurfaceVariant);
    final times = [
      if (row.firstIn != null) l.meInToday(f.time(row.firstIn!)),
      if (row.lastOut != null) l.attHubOut(f.time(row.lastOut!)),
      if (worked != null) l.meBreakTotal(f.duration(Duration(minutes: row.breakMin))),
    ].join(' · ');
    // A ledger row: the date and what happened on the left, the hours worked in their column on the right.
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: Sizes.row2),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: Space.screen, vertical: Space.s12),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(f.date(row.businessDate, withYear: true), style: t.bodyLarge!.copyWith(fontWeight: FontWeight.w600)),
                if (!notStarted && times.isNotEmpty) Text(times, style: meta),
              ]),
            ),
            const SizedBox(width: Space.s12),
            if (notStarted)
              StatusPill(icon: AloIcons.event_busy_rounded, label: l.attHubStatusNotStarted, status: AppStatus.pending)
            else if (worked != null)
              Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                Text(f.duration(worked), style: AppTheme.tabular(t.titleMedium!)),
                Text(l.attHubWorkTime, style: t.bodySmall!.copyWith(color: cs.onSurfaceVariant)),
              ]),
          ]),
          if (!notStarted && absenceStreak)
            Padding(
              padding: const EdgeInsets.only(top: Space.s4),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Icon(AloIcons.warning_amber_rounded, size: 18, color: sem.danger.fg),
                const SizedBox(width: Space.s4),
                Expanded(child: Text(l.lateMakesAbsent, style: t.bodyMedium!.copyWith(color: sem.danger.fg, fontWeight: FontWeight.w600))),
              ]),
            ),
          if (!notStarted && (late || overtime || overBreak))
            Padding(
              padding: const EdgeInsets.only(top: Space.s8),
              child: Wrap(
                spacing: Space.s8,
                runSpacing: Space.s4,
                children: [
                  if (late) LateBadge(kind: kind),
                  if (late)
                    _DayMark(
                      text: lateText(l, f, lateMin: row.lateMin, kind: kind),
                      icon: AloIcons.schedule_rounded,
                      status: absenceStreak || kind == LateKind.big ? AppStatus.overdue : AppStatus.dueToday,
                      semantics: 'late',
                    ),
                  if (overBreak)
                    _DayMark(text: l.attHubOverBreak(f.minutes(row.overBreakMin)), icon: AloIcons.coffee_rounded, status: AppStatus.dueToday, semantics: 'over_break'),
                  if (overtime)
                    _DayMark(
                      text: offDay ? l.attHubOffDayWork(f.minutes(row.overtimeMin)) : l.attHubOvertime(f.minutes(row.overtimeMin)),
                      icon: AloIcons.more_time_rounded,
                      status: AppStatus.paid,
                      semantics: 'overtime',
                    ),
                ],
              ),
            ),
          ?overrideNote,
        ]),
      ),
    );
  }
}

/// One small stamp on a day row: late, break over the limit, overtime (FR-M-051). Icon and words, not only colour.
class _DayMark extends StatelessWidget {
  const _DayMark({required this.text, required this.icon, required this.status, required this.semantics});
  final String text;
  final IconData icon;
  final AppStatus status;
  final String semantics;

  @override
  Widget build(BuildContext context) => KeyedSubtree(key: Key('day-mark-$semantics'), child: StatusPill(icon: icon, label: text, status: status));
}
