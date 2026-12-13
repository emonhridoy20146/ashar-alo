import 'package:ashar_alo/core/theme/alo_icons.dart';
import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/db/app_database.dart' show ColleagueActivityRow;
import '../../../core/feature/feature_manifest.dart';
import '../../../core/settings/ui_prefs.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/status_colors.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/time/clock.dart';
import '../../../core/ui/common.dart';
import '../../../core/ui/refreshable.dart';
import '../../../core/ui/money_text.dart';
import '../../../core/ui/paper_kit.dart';
import '../../../core/ui/status_badge.dart';
import '../../../l10n/app_localizations.dart';
import '../../customers/customers.dart';
import 'team_activity.dart';
import 'work_summary.dart';

/// Today's Work (FR-M-041): everything the signed-in user did on one day,
/// latest first: visits, collections, promises, notes, map pins, calls and
/// tasks reported done. Each feature supplies its own entries through the
/// `workLogSources` extension point; this screen only merges and shows them.
/// The arrows go to earlier days. All from the phone's own data (offline).
class TodayWorkScreen extends ConsumerStatefulWidget {
  const TodayWorkScreen({super.key, this.date});

  /// A business date to open on (`YYYY-MM-DD`); today when null.
  final String? date;

  @override
  ConsumerState<TodayWorkScreen> createState() => _TodayWorkState();
}

class _TodayWorkState extends ConsumerState<TodayWorkScreen> {
  final _sources = <String, List<WorkLogEntry>>{};
  final _subs = <StreamSubscription<List<WorkLogEntry>>>[];
  String? _date;
  bool _team = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_date == null) _show(widget.date ?? ref.read(todayProvider));
  }

  void _show(String date) {
    for (final s in _subs) {
      s.cancel();
    }
    _subs.clear();
    _sources.clear();
    _date = date;
    for (final m in ref.read(featureManifestsProvider)) {
      for (final s in m.workLogSources) {
        _subs.add(
          s.watch(context, ref, date).listen((v) {
            if (mounted) setState(() => _sources['${m.name}/${s.id}'] = v);
          }),
        );
      }
    }
  }

  @override
  void dispose() {
    for (final s in _subs) {
      s.cancel();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final f = ref.watch(fmtProvider);
    final lang = Localizations.localeOf(context).languageCode;
    final today = ref.watch(todayProvider);
    final date = _date ?? today;
    final names = {
      for (final c
          in ref.watch(allCustomersProvider).value ?? const <Customer>[])
        c.id: c.nameOf(lang),
    };
    final items = orderWork([for (final v in _sources.values) ...v]);
    final sum = summarizeWork(items);
    final team = _team
        ? (ref.watch(teamActivityProvider(date)).value ?? const [])
        : const <ColleagueActivityRow>[];

    final cs = Theme.of(context).colorScheme;
    const rule = Divider(height: 1, indent: Space.screen, endIndent: Space.screen);
    return Scaffold(
      // The bar only carries the back arrow and the two day arrows; the day and the page's name are on the paper.
      appBar: paperAppBar(
        context,
        actions: [
          IconButton(
            tooltip: l.workPrevDay,
            onPressed: () => setState(() => _show(shiftBusinessDate(date, -1))),
            icon: const Icon(AloIcons.chevron_left_rounded),
          ),
          IconButton(
            tooltip: l.workNextDay,
            onPressed: date.compareTo(today) >= 0 ? null : () => setState(() => _show(shiftBusinessDate(date, 1))),
            icon: const Icon(AloIcons.chevron_right_rounded),
          ),
          const SizedBox(width: Space.s8),
        ],
      ),
      body: PullToRefresh(
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(
              child: date == today
                  ? PageHead(kicker: f.date(date, withYear: true), title: l.todayWorkBtn)
                  : PageHead(kicker: l.todayWorkBtn, title: f.date(date, withYear: true)),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: Space.screen),
                child: SegmentedButton<bool>(
                  showSelectedIcon: false,
                  segments: [
                    ButtonSegment(value: false, icon: const Icon(AloIcons.person_rounded), label: Text(l.workTabMine)),
                    ButtonSegment(value: true, icon: const Icon(AloIcons.groups_rounded), label: Text(l.workTabTeam)),
                  ],
                  selected: {_team},
                  onSelectionChanged: (s) => setState(() => _team = s.first),
                ),
              ),
            ),
            if (_team)
              if (team.isEmpty)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: EmptyState(icon: AloIcons.groups_rounded, title: l.teamEmptyTitle, body: l.teamEmptyBody),
                )
              else ...[
                const SliverToBoxAdapter(child: SizedBox(height: Space.s20)),
                SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.symmetric(horizontal: Space.screen), child: Container(height: 1.5, color: cs.onSurface))),
                SliverList.separated(
                  itemCount: team.length,
                  separatorBuilder: (_, _) => rule,
                  itemBuilder: (_, i) => TeamActivityTile(row: team[i], customerName: names[team[i].customerId]),
                ),
                const SliverToBoxAdapter(child: rule),
                const SliverToBoxAdapter(child: SizedBox(height: Space.s48)),
              ]
            else ...[
              // The day in figures: one ruled strip, not a row of coloured chips.
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(Space.screen, Space.s20, Space.screen, 0),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    FigureStrip(figures: [
                      Figure(label: l.todayVisits, value: Text(f.num(sum.visits))),
                      Figure(label: l.workPosted, value: MoneyText(sum.postedPoisha, style: Theme.of(context).textTheme.titleLarge)),
                      if (sum.promises > 0) Figure(label: l.workPromises, value: Text(f.num(sum.promises))),
                    ]),
                    Container(height: 1, color: cs.outlineVariant),
                    if (sum.pendingPoisha > 0) ...[
                      const SizedBox(height: Space.s12),
                      StatusBadge(AppStatus.pending, label: '${l.perfPendingErp}: ${f.money(sum.pendingPoisha)}'),
                    ],
                  ]),
                ),
              ),
              if (items.isEmpty)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: EmptyState(icon: AloIcons.work_history_rounded, title: l.workEmptyTitle, body: l.workEmptyBody),
                )
              else ...[
                const SliverToBoxAdapter(child: SizedBox(height: Space.s12)),
                SliverList.separated(
                  itemCount: items.length,
                  separatorBuilder: (_, _) => rule,
                  itemBuilder: (_, i) => _WorkTile(item: items[i], customerName: items[i].customerId == null ? null : names[items[i].customerId]),
                ),
                const SliverToBoxAdapter(child: rule),
                const SliverToBoxAdapter(child: SizedBox(height: Space.s48)),
              ],
            ],
          ],
        ),
      ),
    );
  }
}

class _WorkTile extends ConsumerWidget {
  const _WorkTile({required this.item, required this.customerName});
  final WorkLogEntry item;
  final String? customerName;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final f = ref.watch(fmtProvider);
    final l = AppLocalizations.of(context);
    final cs = Theme.of(context).colorScheme;
    final sem = context.semanticColors;
    final sc = context.statusColors;
    final style = switch (item.kind) {
      WorkKind.visit => sem.info,
      WorkKind.collection =>
        item.pending ? sc.of(AppStatus.pending) : sc.of(AppStatus.paid),
      WorkKind.promise => sc.of(AppStatus.promised),
      WorkKind.pin => sem.success,
      WorkKind.task => sem.success,
      WorkKind.note || WorkKind.call => StatusStyle(
        fg: cs.onSurfaceVariant,
        bg: cs.surfaceContainerHigh,
      ),
    };
    // an entry's own page (a receipt, a task) comes first; otherwise its customer
    final target =
        item.route ??
        (item.customerId != null ? '/customers/${item.customerId}' : null);
    // The customer's name leads when there is one; what was done follows.
    final lines = [
      if (customerName != null) item.title,
      if (item.subtitle != null && item.subtitle!.isNotEmpty) item.subtitle!,
      if (item.kind == WorkKind.collection && item.pending) l.receiptPendingErp,
      if (item.kind == WorkKind.pin && item.pending) l.pinPending,
    ];
    return WorkLedgerRow(
      onTap: target == null ? null : () => context.push(target),
      time: f.time(item.at),
      icon: item.icon,
      tone: style,
      title: customerName ?? item.title,
      meta: lines.join(' · '),
      amountPoisha: item.amountPoisha,
    );
  }
}

/// One thing done, as a ledger row: when (with the mark of what it was) on the left, who and what in the middle,
/// the amount in its column on the right. Used for my own work and for a colleague's.
class WorkLedgerRow extends StatelessWidget {
  const WorkLedgerRow({super.key, required this.time, required this.icon, required this.tone, required this.title, this.meta = '', this.amountPoisha, this.onTap});
  final String time;
  final IconData icon;
  final StatusStyle tone;
  final String title;
  final String meta;
  final int? amountPoisha;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    return InkWell(
      onTap: onTap,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: Sizes.row2),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: Space.screen, vertical: Space.s12),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            SizedBox(
              width: 68,
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: AlignmentDirectional.centerStart,
                  child: Text(time, style: AppTheme.tabular(t.labelMedium!).copyWith(color: cs.onSurfaceVariant), maxLines: 1),
                ),
                const SizedBox(height: Space.s4),
                Icon(icon, size: 18, color: tone.fg),
              ]),
            ),
            const SizedBox(width: Space.s8),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(title, style: t.bodyLarge!.copyWith(fontWeight: FontWeight.w600), maxLines: 1, overflow: TextOverflow.ellipsis),
                if (meta.isNotEmpty) Text(meta, style: t.bodySmall!.copyWith(color: cs.onSurfaceVariant), maxLines: 2, overflow: TextOverflow.ellipsis),
              ]),
            ),
            if (amountPoisha != null) ...[const SizedBox(width: Space.s8), MoneyText(amountPoisha!, style: t.titleMedium)],
          ]),
        ),
      ),
    );
  }
}
