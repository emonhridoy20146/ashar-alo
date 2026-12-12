import 'package:ashar_alo/core/theme/alo_icons.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/permissions/permission_service.dart';
import '../../../core/providers.dart';
import '../../../core/settings/ui_prefs.dart';
import '../../../core/theme/status_colors.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/time/clock.dart';
import '../../../core/ui/busy.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/ui/common.dart';
import '../../../core/ui/status_badge.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/auth.dart';
import 'att_ui.dart';
import 'leave_data.dart';

String leaveTypeLabel(AppLocalizations l, LeaveType t) => switch (t) {
      LeaveType.casual => l.leaveTypeCasual,
      LeaveType.sick => l.leaveTypeSick,
      LeaveType.other => l.leaveTypeOther,
    };

String weekdayName(AppLocalizations l, int serverWeekday) => switch (serverWeekday) {
      0 => l.weekdaySun,
      1 => l.weekdayMon,
      2 => l.weekdayTue,
      3 => l.weekdayWed,
      4 => l.weekdayThu,
      5 => l.weekdayFri,
      _ => l.weekdaySat,
    };

String leaveErrorText(AppLocalizations l, LeaveError e) => switch (e) {
      LeaveError.offline => l.leaveNeedsInternet,
      LeaveError.overlaps => l.leaveErrOverlaps,
      LeaveError.tooLong => l.leaveErrTooLong,
      LeaveError.alreadyDecided => l.leaveErrDecided,
      LeaveError.failed => l.errorGeneric,
    };

/// Status as colour + icon + label.
class LeaveStatusChip extends StatelessWidget {
  const LeaveStatusChip({super.key, required this.status});
  final LeaveStatus status;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final (st, icon, label) = switch (status) {
      LeaveStatus.pending => (AppStatus.dueToday, AloIcons.hourglass_top_rounded, l.leavePending),
      LeaveStatus.approved => (AppStatus.paid, AloIcons.check_circle_rounded, l.leaveApproved),
      LeaveStatus.rejected => (AppStatus.overdue, AloIcons.cancel_rounded, l.leaveRejected),
      LeaveStatus.cancelled => (AppStatus.pending, AloIcons.block_rounded, l.leaveCancelled),
    };
    return StatusPill(icon: icon, label: label, status: st);
  }
}

/// My requests (online, cached for offline reading).
final myLeaveProvider = FutureProvider.autoDispose<Cached<List<LeaveRequest>>>((ref) => ref.read(leaveServiceProvider).mine());

/// `/attendance/leave`: my requests and the button to ask.
class LeaveScreen extends ConsumerWidget {
  const LeaveScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final f = ref.watch(fmtProvider);
    final res = ref.watch(myLeaveProvider);
    final data = res.value;
    final items = data?.value ?? const <LeaveRequest>[];
    return Scaffold(
      appBar: AppBar(),
      body: RefreshIndicator(
        onRefresh: () => ref.refresh(myLeaveProvider.future),
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.only(bottom: Space.s32),
          children: [
            PageHead(kicker: l.attHubTitle, title: l.leaveTitle),
            if (res.isLoading && data == null) const RowSkeletons(),
            if (data?.error != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(Space.screen, 0, Space.screen, Space.s12),
                child: InfoBanner(
                  icon: AloIcons.cloud_off_rounded,
                  tone: BannerTone.warning,
                  text: data!.fetchedAt != null ? l.leaveCachedAt(f.dateTime(data.fetchedAt!)) : leaveErrorText(l, data.error!),
                ),
              ),
            if (data != null && items.isEmpty && data.error == null)
              EmptyState(icon: AloIcons.beach_access_rounded, title: l.leaveEmpty, body: l.leaveEmptyBody),
            // Ledger rows on the paper, one per request.
            if (items.isNotEmpty) Padding(padding: const EdgeInsets.symmetric(horizontal: Space.screen), child: Container(height: 1.5, color: Theme.of(context).colorScheme.onSurface)),
            for (var i = 0; i < items.length; i++) ...[
              if (i > 0) rowRule,
              _LeaveCard(request: items[i]),
            ],
          ],
        ),
      ),
      // The one action of the page, as a pill above the system bar (no floating button).
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(Space.screen, Space.s12, Space.screen, Space.s12),
          child: SizedBox(
            height: Sizes.primaryButton,
            child: FilledButton.icon(
              key: const Key('leave-new'),
              onPressed: () async {
                final sent = await context.push<bool>('/attendance/leave/new');
                if (sent == true) ref.invalidate(myLeaveProvider);
              },
              icon: const Icon(AloIcons.add_rounded),
              label: Text(l.leaveNew),
            ),
          ),
        ),
      ),
    );
  }
}

class _LeaveCard extends ConsumerWidget {
  const _LeaveCard({required this.request});
  final LeaveRequest request;

  Future<void> _cancel(BuildContext context, WidgetRef ref) async {
    final l = AppLocalizations.of(context);
    final f = ref.read(fmtProvider);
    final ok = await showDialog<bool>(
      context: context,
      builder: (d) => AlertDialog(
        title: Text(l.leaveCancelTitle),
        content: Text(l.leaveCancelBody(f.date(request.from), f.date(request.to))),
        actions: [
          TextButton(onPressed: () => Navigator.of(d).pop(false), child: Text(l.actionBack)),
          FilledButton(onPressed: () => Navigator.of(d).pop(true), child: Text(l.leaveCancelConfirm)),
        ],
      ),
    );
    if (ok != true || !context.mounted) return;
    final err = await ref.read(leaveServiceProvider).cancel(request.id);
    if (!context.mounted) return;
    ref.invalidate(myLeaveProvider);
    showAppSnack(context, err == null ? l.leaveCancelDone : leaveErrorText(l, err), icon: err == null ? AloIcons.check_circle_rounded : AloIcons.error_rounded);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final f = ref.watch(fmtProvider);
    final range = request.from == request.to ? f.date(request.from, withYear: true) : '${f.date(request.from)} – ${f.date(request.to, withYear: true)}';
    return Padding(
      padding: const EdgeInsets.fromLTRB(Space.screen, Space.s12, Space.screen, Space.s8),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(child: Text('${leaveTypeLabel(l, request.type)} · ${l.leaveDays(f.num(request.days))}', style: t.titleMedium)),
          const SizedBox(width: Space.s8),
          LeaveStatusChip(status: request.status),
        ]),
        const SizedBox(height: Space.s2),
        Text(range, style: t.bodyLarge),
        if (request.reason.isNotEmpty) ...[
          const SizedBox(height: Space.s4),
          Text(request.reason, style: t.bodyMedium!.copyWith(color: cs.onSurfaceVariant)),
        ],
        if (request.status == LeaveStatus.rejected && (request.decisionReason?.isNotEmpty ?? false)) ...[
          const SizedBox(height: Space.s8),
          Text(l.leaveManagerSaid(request.decisionReason!), style: t.bodyMedium!.copyWith(color: context.semanticColors.danger.fg)),
        ],
        const SizedBox(height: Space.s4),
        Row(children: [
          Expanded(child: Text(l.leaveAskedAt(f.dateTime(request.createdAt)), style: t.bodySmall!.copyWith(color: cs.onSurfaceVariant))),
          if (request.cancellable)
            TextButton.icon(
              style: TextButton.styleFrom(minimumSize: const Size(Sizes.minTarget, Sizes.minTarget)),
              onPressed: () => _cancel(context, ref),
              icon: const Icon(AloIcons.undo_rounded),
              label: Text(l.leaveCancelAction),
            )
          else
            const SizedBox(height: Space.s4),
        ]),
      ]),
    );
  }
}

/// `/attendance/leave/new`: type, dates and reason; sent online.
class LeaveRequestScreen extends ConsumerStatefulWidget {
  const LeaveRequestScreen({super.key});
  @override
  ConsumerState<LeaveRequestScreen> createState() => _LeaveRequestScreenState();
}

class _LeaveRequestScreenState extends ConsumerState<LeaveRequestScreen> {
  LeaveType _type = LeaveType.casual;
  late String _today;
  late String _from;
  late String _to;
  final _reason = TextEditingController();
  bool _sending = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _today = ref.read(clockProvider).businessDate();
    _from = addDaysYmd(_today, 1);
    _to = _from;
  }

  @override
  void dispose() {
    _reason.dispose();
    super.dispose();
  }

  Future<String?> _pick(String initial, String first) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: parseBusinessDate(initial),
      firstDate: parseBusinessDate(first),
      lastDate: parseBusinessDate(addDaysYmd(_today, 365)),
    );
    return picked == null ? null : ymdOf(picked);
  }

  Future<void> _send() async {
    final l = AppLocalizations.of(context);
    final mine = (await ref.read(leaveServiceProvider).mine()).value;
    final check = checkLeaveForm(from: _from, to: _to, mine: mine);
    if (check != null) {
      setState(() => _error = switch (check) {
            LeaveFormError.toBeforeFrom => l.leaveErrToBeforeFrom,
            LeaveFormError.tooLong => l.leaveErrTooLong,
            LeaveFormError.overlaps => l.leaveErrOverlaps,
          });
      return;
    }
    setState(() {
      _sending = true;
      _error = null;
    });
    final (r, err) = await ref.read(leaveServiceProvider).request(type: _type, from: _from, to: _to, reason: _reason.text);
    if (!mounted) return;
    setState(() => _sending = false);
    if (r != null) {
      showAppSnack(context, l.leaveSent);
      context.pop(true);
    } else {
      setState(() => _error = leaveErrorText(l, err!));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final f = ref.watch(fmtProvider);
    final days = leaveDays(_from, _to);
    return Scaffold(
      appBar: AppBar(),
      body: ListView(
        padding: const EdgeInsets.only(bottom: Space.s32),
        children: [
          PageHead(kicker: l.leaveTitle, title: l.leaveNew),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: Space.screen),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(l.leaveType, style: t.labelLarge!.copyWith(color: cs.onSurfaceVariant)),
              const SizedBox(height: Space.s8),
              Wrap(spacing: Space.s8, runSpacing: Space.s8, children: [
                for (final type in LeaveType.values)
                  ChoiceChip(showCheckmark: false, selected: _type == type, label: Text(leaveTypeLabel(l, type)), onSelected: (_) => setState(() => _type = type)),
              ]),
              const SizedBox(height: Space.s20),
              // The two dates as rows of one sheet, each the full width (a long Bangla date never wraps in half a row).
              Card(
                clipBehavior: Clip.antiAlias,
                child: Column(children: [
                  _DateField(
                    label: l.leaveFrom,
                    value: '${f.date(_from, withYear: true)} · ${weekdayName(l, weekdayOf(_from))}',
                    onTap: () async {
                      // Sick leave is often asked for afterwards; the server takes past days.
                      final d = await _pick(_from, addDaysYmd(_today, -30));
                      if (d == null) return;
                      setState(() {
                        _from = d;
                        if (_to.compareTo(d) < 0) _to = d;
                        _error = null;
                      });
                    },
                  ),
                  const Divider(height: 1, indent: Space.screen),
                  _DateField(
                    label: l.leaveTo,
                    value: '${f.date(_to, withYear: true)} · ${weekdayName(l, weekdayOf(_to))}',
                    onTap: () async {
                      final d = await _pick(_to, _from);
                      if (d == null) return;
                      setState(() {
                        _to = d;
                        _error = null;
                      });
                    },
                  ),
                ]),
              ),
              const SizedBox(height: Space.s12),
              Text(days > 0 ? l.leaveTotalDays(f.num(days)) : l.leaveErrToBeforeFrom, style: t.titleLarge!.copyWith(color: days > 0 ? null : context.semanticColors.danger.fg)),
              const SizedBox(height: Space.s24),
              // Label above the field, not floating inside it (design guide §2.3).
              Text(l.leaveReason, style: t.labelLarge!.copyWith(color: cs.onSurfaceVariant)),
              const SizedBox(height: Space.s8),
              Semantics(
                label: l.leaveReason,
                child: TextField(
                  controller: _reason,
                  maxLength: 500,
                  minLines: 2,
                  maxLines: 5,
                  decoration: InputDecoration(hintText: l.leaveReasonHint),
                ),
              ),
              const SizedBox(height: Space.s8),
              InfoBanner(icon: AloIcons.wifi_rounded, text: l.leaveOnlineNote),
              if (_error != null) ...[
                const SizedBox(height: Space.s12),
                InfoBanner(icon: AloIcons.error_rounded, tone: BannerTone.danger, text: _error!),
              ],
            ]),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(Space.screen, Space.s12, Space.screen, Space.s12),
          child: SizedBox(
            height: Sizes.primaryButton,
            child: FilledButton.icon(
              onPressed: _sending || days == 0 ? null : _send,
              icon: _sending ? const SizedBox.square(dimension: 20, child: CircularProgressIndicator(strokeWidth: 2)) : const Icon(AloIcons.send_rounded),
              label: BusyLabel(busy: _sending, label: l.leaveSend),
            ),
          ),
        ),
      ),
    );
  }
}

class _DateField extends StatelessWidget {
  const _DateField({required this.label, required this.value, required this.onTap});
  final String label;
  final String value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    return Semantics(
      button: true,
      child: InkWell(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: Sizes.row2),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(Space.screen, Space.s12, Space.s16, Space.s12),
            child: Row(children: [
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
                  Text(label, style: t.bodySmall!.copyWith(color: cs.onSurfaceVariant)),
                  Text(value, style: t.bodyLarge!.copyWith(fontWeight: FontWeight.w600)),
                ]),
              ),
              const SizedBox(width: Space.s8),
              Icon(AloIcons.calendar_month_rounded, color: cs.primary),
            ]),
          ),
        ),
      ),
    );
  }
}

class _CalendarData {
  const _CalendarData(this.shift, this.holidays, this.leave);
  final Cached<MyShift?> shift;
  final Cached<List<Holiday>> holidays;
  final Cached<List<LeaveRequest>> leave;
}

final _calendarProvider = FutureProvider.autoDispose.family<_CalendarData, int>((ref, year) async {
  final svc = ref.read(leaveServiceProvider);
  final branchId = ref.read(sessionProvider).user?.branchIds.firstOrNull;
  final r = await Future.wait([svc.myShift(), svc.holidays(year, branchId: branchId), svc.mine()]);
  return _CalendarData(r[0] as Cached<MyShift?>, r[1] as Cached<List<Holiday>>, r[2] as Cached<List<LeaveRequest>>);
});

/// `/attendance/calendar`: my shift, this year's holidays and my approved leave.
class WorkCalendarScreen extends ConsumerStatefulWidget {
  const WorkCalendarScreen({super.key});
  @override
  ConsumerState<WorkCalendarScreen> createState() => _WorkCalendarScreenState();
}

class _WorkCalendarScreenState extends ConsumerState<WorkCalendarScreen> {
  late int _year;

  @override
  void initState() {
    super.initState();
    _year = int.parse(ref.read(clockProvider).businessDate().substring(0, 4));
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final f = ref.watch(fmtProvider);
    final lang = Localizations.localeOf(context).languageCode;
    final today = ref.watch(clockProvider).businessDate();
    final thisYear = int.parse(today.substring(0, 4));
    final res = ref.watch(_calendarProvider(_year));
    final data = res.value;
    final shift = data?.shift.value;
    final cachedAt = [data?.shift.fetchedAt, data?.holidays.fetchedAt].whereType<DateTime>().firstOrNull;
    final offline = data != null && (data.shift.error ?? data.holidays.error) != null;
    final approved = [
      for (final r in data?.leave.value ?? const <LeaveRequest>[])
        if (r.status == LeaveStatus.approved && r.to.compareTo(today) >= 0) r,
    ]..sort((a, b) => a.from.compareTo(b.from));

    const side = EdgeInsets.symmetric(horizontal: Space.screen);
    final tint = Lamp.tintOf(Theme.of(context).brightness);
    return Scaffold(
      appBar: AppBar(),
      body: RefreshIndicator(
        onRefresh: () => ref.refresh(_calendarProvider(_year).future),
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.only(bottom: Space.s32),
          children: [
            PageHead(kicker: f.date(today, withYear: true), title: l.calendarTitle),
            if (offline)
              Padding(
                padding: side.copyWith(bottom: Space.s12),
                child: InfoBanner(icon: AloIcons.cloud_off_rounded, tone: BannerTone.warning, text: cachedAt != null ? l.leaveCachedAt(f.dateTime(cachedAt)) : l.leaveNeedsInternet),
              ),
            if (res.isLoading && data == null) const RowSkeletons(rows: 4),
            // My shift: the hours as the figure, between an ink rule and a hairline. Not a card.
            if (shift != null)
              Padding(
                padding: side,
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: Space.s12),
                  decoration: BoxDecoration(border: Border(top: BorderSide(color: cs.onSurface, width: 1.5), bottom: BorderSide(color: cs.outlineVariant))),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(l.calendarMyShift, style: t.labelLarge!.copyWith(color: cs.onSurfaceVariant)),
                    Text(l.calendarShiftHours(f.num(shift.start), f.num(shift.end)), style: AppTheme.tabular(t.headlineMedium!)),
                    Text(shift.isDefault || shift.name.isEmpty ? l.calendarDefaultShift : shift.name, style: t.bodyLarge!.copyWith(fontWeight: FontWeight.w600)),
                    const SizedBox(height: Space.s8),
                    Text(
                      shift.weeklyOff.isEmpty ? l.calendarNoWeeklyOff : l.calendarWeeklyOff(shift.weeklyOff.map((d) => weekdayName(l, d)).join(', ')),
                      style: t.bodyMedium,
                    ),
                    Text(l.calendarLateGrace(f.minutes(shift.lateGraceMin), f.minutes(shift.maxBreakMin)), style: t.bodySmall!.copyWith(color: cs.onSurfaceVariant)),
                  ]),
                ),
              ),
            if (approved.isNotEmpty) ...[
              SectionHeader(l.calendarMyLeave, count: f.num(approved.length)),
              for (var i = 0; i < approved.length; i++) ...[
                if (i > 0) rowRule,
                _CalendarRow(
                  title: approved[i].from == approved[i].to ? f.date(approved[i].from, withYear: true) : '${f.date(approved[i].from)} – ${f.date(approved[i].to, withYear: true)}',
                  meta: '${leaveTypeLabel(l, approved[i].type)} · ${l.leaveDays(f.num(approved[i].days))}',
                  trailing: Icon(AloIcons.beach_access_rounded, size: 22, color: context.semanticColors.success.fg),
                ),
              ],
            ],
            SectionHeader(
              l.calendarHolidays,
              count: data == null ? null : f.num(data.holidays.value.length),
              trailing: Padding(
                padding: const EdgeInsets.only(right: Space.s12),
                child: SegmentedButton<int>(
                  showSelectedIcon: false,
                  segments: [for (final y in [thisYear, thisYear + 1]) ButtonSegment(value: y, label: Text(f.num(y)))],
                  selected: {_year},
                  onSelectionChanged: (s) => setState(() => _year = s.first),
                ),
              ),
            ),
            if (data != null && data.holidays.value.isEmpty)
              EmptyState(icon: AloIcons.event_busy_rounded, title: l.calendarNoHolidays, body: l.calendarNoHolidaysBody)
            else if (data != null)
              // Flat rows divided by hairlines; today carries the lamp tint, days gone by fade.
              for (var i = 0; i < data.holidays.value.length; i++) ...[
                if (i > 0) rowRule,
                Builder(builder: (context) {
                  final h = data.holidays.value[i];
                  return Opacity(
                    opacity: h.date.compareTo(today) < 0 ? 0.6 : 1,
                    child: _CalendarRow(
                      color: h.date == today ? tint : null,
                      title: h.name.of(lang),
                      meta: '${f.date(h.date, withYear: true)} · ${weekdayName(l, weekdayOf(h.date))}',
                      trailing: Text(h.national ? l.calendarNational : l.calendarBranch, style: t.labelMedium!.copyWith(color: cs.onSurfaceVariant)),
                    ),
                  );
                }),
              ],
          ],
        ),
      ),
    );
  }
}

/// One day (or span) of the work calendar as a ledger row: what, when, and a mark on the right.
class _CalendarRow extends StatelessWidget {
  const _CalendarRow({required this.title, required this.meta, required this.trailing, this.color});
  final String title;
  final String meta;
  final Widget trailing;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    return Container(
      color: color,
      constraints: const BoxConstraints(minHeight: Sizes.row2),
      padding: const EdgeInsets.symmetric(horizontal: Space.screen, vertical: Space.s12),
      child: Row(children: [
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
            Text(title, style: t.bodyLarge!.copyWith(fontWeight: FontWeight.w600)),
            Text(meta, style: t.bodyMedium!.copyWith(color: cs.onSurfaceVariant)),
          ]),
        ),
        const SizedBox(width: Space.s12),
        trailing,
      ]),
    );
  }
}

/// Me: leave and the work calendar.
class LeaveMeEntry extends ConsumerWidget {
  const LeaveMeEntry({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final canLeave = ref.watch(accessProvider).can(Perm.leaveRequest);
    return AppCard(
      padding: EdgeInsets.zero,
      child: Column(children: [
        if (canLeave) ...[
          ListTile(
            minTileHeight: 64,
            leading: const Icon(AloIcons.beach_access_rounded),
            title: Text(l.leaveTitle),
            subtitle: Text(l.leaveMeSubtitle),
            trailing: const Icon(AloIcons.chevron_right_rounded),
            onTap: () => context.push('/attendance/leave'),
          ),
          const Divider(height: 1, indent: Space.screen),
        ],
        ListTile(
          minTileHeight: 64,
          leading: const Icon(AloIcons.calendar_month_rounded),
          title: Text(l.calendarTitle),
          subtitle: Text(l.calendarMeSubtitle),
          trailing: const Icon(AloIcons.chevron_right_rounded),
          onTap: () => context.push('/attendance/calendar'),
        ),
      ]),
    );
  }
}
