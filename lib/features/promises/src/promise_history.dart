import 'package:ashar_alo/core/theme/alo_icons.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/settings/ui_prefs.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/status_colors.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/ui/common.dart';
import '../../../core/ui/money_text.dart';
import '../../../core/ui/paper_kit.dart';
import '../../../core/ui/refreshable.dart';
import '../../../l10n/app_localizations.dart';
import '../../customers/customers.dart';
import 'promises.dart' show promiseMakerLabel;
import 'promise_history_data.dart';

/// "ভাঙা ×N"-style status of one history row: icon, tone and words (✅ kept · 🟠 partial · 🔴 broken · ⏳ open).
({IconData icon, StatusStyle style, String label}) historyStatusLook(BuildContext context, String status) {
  final l = AppLocalizations.of(context);
  final sem = context.semanticColors;
  final cs = Theme.of(context).colorScheme;
  final neutral = StatusStyle(fg: cs.onSurfaceVariant, bg: cs.surfaceContainerHigh);
  return switch (status) {
    'kept' => (icon: AloIcons.check_circle_rounded, style: sem.success, label: l.promiseStatusKept),
    'partially_kept' => (icon: AloIcons.incomplete_circle_rounded, style: sem.warning, label: l.promiseStatusPartial),
    'broken' => (icon: AloIcons.heart_broken_rounded, style: sem.danger, label: l.promiseStatusBroken),
    'cancelled' => (icon: AloIcons.block_rounded, style: neutral, label: l.promiseStatusCancelled),
    'superseded' => (icon: AloIcons.swap_horiz_rounded, style: neutral, label: l.promiseStatusSuperseded),
    _ => (icon: AloIcons.hourglass_top_rounded, style: context.statusColors.of(AppStatus.promised), label: l.promiseStatusOpen),
  };
}

/// What the phone knows of a customer's promises: its own rows plus the latest promise of the server's cycle
/// (`promiseCycle.latest`) when no row names it, so a customer whose promises were all made elsewhere still shows
/// the one their state comes from, offline.
List<PromiseHistoryItem> knownPromises(List<PromiseHistoryItem> local, PromiseCycle cycle) {
  final l = cycle.latest;
  if (l == null || local.any((x) => x.id == l.id || x.clientId == l.id)) return local;
  final item = PromiseHistoryItem(
    id: l.id,
    status: l.status,
    createdDate: l.createdDate,
    promisedDate: l.promisedDate,
    amountPoisha: l.promisedAmountPoisha,
    paidTowardsPoisha: l.paidTowardsPoisha,
    createdByName: l.createdByName,
    createdBy: l.createdBy,
    maker: l.maker,
    owner: l.owner,
    sortKey: l.createdDate,
  );
  return [...local, item]..sort((a, b) => b.sortKey.compareTo(a.sortKey));
}

/// This month's promises in words: "এই মাসে ৩ promise · ১ রেখেছেন · ১ ভাঙা · ১ আংশিক".
String monthSummaryText(AppLocalizations l, Fmt f, PromiseMonth m) {
  if (m.isEmpty) return l.promiseMonthNone;
  return [
    l.promiseMonthMade(f.num(m.made)),
    if (m.kept > 0) l.promiseMonthKept(f.num(m.kept)),
    if (m.broken > 0) l.promiseMonthBroken(f.num(m.broken)),
    if (m.partial > 0) l.promiseMonthPartial(f.num(m.partial)),
  ].join(' · ');
}

/// The customer page's "Promise history" section (FR-M-086): where the customer stands (the row's marker), this
/// month in one line, the latest few promises the phone knows (offline) and "সব দেখুন" to the full history.
class PromiseHistorySection extends ConsumerWidget {
  const PromiseHistorySection({super.key, required this.customerId});
  final String customerId;
  static const _latest = 3;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final f = ref.watch(fmtProvider);
    final c = ref.watch(customerProvider(customerId)).value;
    final items = knownPromises(ref.watch(localPromiseHistoryProvider(customerId)).value ?? const <PromiseHistoryItem>[], c?.promiseCycle ?? PromiseCycle.none);
    final month = (c?.promiseCycle ?? PromiseCycle.none).monthOn(ref.watch(todayProvider));
    // One sheet for the whole group: a ledger head, the month in a line, then the promises as ruled rows.
    return Card(
      key: const Key('promise-history-section'),
      child: Padding(
        padding: const EdgeInsets.only(top: Space.s16, bottom: Space.s4),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: Space.screen),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Row(children: [
                Icon(AloIcons.handshake_rounded, size: 20, color: cs.onSurfaceVariant),
                const SizedBox(width: Space.s8),
                Flexible(child: Semantics(header: true, child: Text(l.promiseHistoryTitle, style: t.labelLarge!.copyWith(color: cs.onSurfaceVariant)))),
                const SizedBox(width: Space.s12),
                Expanded(child: Container(height: 1, color: cs.outlineVariant)),
              ]),
              const SizedBox(height: Space.s8),
              Text(monthSummaryText(l, f, month), key: const Key('promise-month-summary'), style: t.bodyMedium),
              if (c != null) ...[
                const SizedBox(height: Space.s8),
                Align(alignment: AlignmentDirectional.centerStart, child: PromiseCycleMark(customer: c)),
              ],
              if (items.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: Space.s8),
                  child: Text(l.promiseHistoryEmpty, style: t.bodyMedium!.copyWith(color: cs.onSurfaceVariant)),
                )
              else
                const SizedBox(height: Space.s12),
            ]),
          ),
          for (final p in items.take(_latest)) ...[
            const Divider(height: 1, indent: Space.screen, endIndent: Space.screen),
            Padding(padding: const EdgeInsets.symmetric(horizontal: Space.screen), child: PromiseHistoryTile(item: p, dense: true, branchCode: c?.row.branchCode)),
          ],
          if (items.isNotEmpty) const Divider(height: 1, indent: Space.screen, endIndent: Space.screen),
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: Space.s8),
              child: TextButton.icon(
                key: const Key('promise-history-all'),
                style: TextButton.styleFrom(minimumSize: const Size(Sizes.minTarget, Sizes.minTarget)),
                onPressed: () => context.push('/promises/history/$customerId'),
                icon: const Icon(AloIcons.arrow_forward_rounded),
                iconAlignment: IconAlignment.end,
                label: Text(l.promiseHistorySeeAll),
              ),
            ),
          ),
        ]),
      ),
    );
  }
}

/// One promise of the history: status icon, amount and promised date, who made it and when, paid towards it, the
/// follow-up attempt and the note. TalkBack reads it as one line.
class PromiseHistoryTile extends ConsumerWidget {
  const PromiseHistoryTile({super.key, required this.item, this.dense = false, this.branchCode});
  final PromiseHistoryItem item;
  final bool dense;

  /// The customer's branch code, after the maker's name.
  final String? branchCode;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final f = ref.watch(fmtProvider);
    final look = historyStatusLook(context, item.status);
    final title = l.promiseHistoryRow(f.money(item.amountPoisha), item.promisedDate.isEmpty ? '—' : f.date(item.promisedDate));
    final lines = [
      [
        ?promiseMakerLabel(
          l,
          mine: item.mine,
          makerId: item.maker?.id ?? item.createdBy,
          makerName: (item.maker?.name.isNotEmpty ?? false) ? item.maker!.name : item.createdByName,
          myId: ref.watch(myCustomerUserIdProvider),
          branchCode: item.maker?.branchCode ?? branchCode,
        ),
        if (item.createdDate != null) l.promiseHistoryMadeOn(f.date(item.createdDate!)),
      ].join(' · '),
      // 1.64.0: the customer's assignee then, when someone else made the promise.
      if (item.owner != null && item.owner!.name.isNotEmpty && (item.maker?.id ?? item.createdBy) != null && item.owner!.id != (item.maker?.id ?? item.createdBy))
        l.promiseOwnerIs(_person(item.owner!)),
      // Who paid towards it: field collections (with "pending in ERP" until the ERP has them) and ERP payments.
      for (final c in item.collections)
        l.promisePaidByCollection(f.money(c.amountPoisha), c.date.isEmpty ? '—' : f.date(c.date), c.collector == null ? '—' : _person(c.collector!)) + (c.inErp ? '' : ' · ${l.promisePendingInErp}'),
      for (final p in item.erpPayments)
        [
          l.promisePaidByErp(f.money(p.amountPoisha), p.date.isEmpty ? '—' : f.date(p.date)),
          if (p.collector != null) l.promiseCollectedBy(_person(p.collector!)) else if (p.office) l.promisePaidAtOffice,
          if (p.registeredBy != null) l.promiseRegisteredBy(p.registeredByCode == null ? p.registeredBy! : '${p.registeredBy} · ${p.registeredByCode}'),
        ].join(' · '),
      if (item.paidTowardsPoisha > 0 || item.status == 'partially_kept')
        l.promiseHistoryPaidTowards(f.money(item.paidTowardsPoisha), f.money(item.amountPoisha)),
      if (item.note != null && item.note!.trim().isNotEmpty) item.note!.trim(),
    ].where((x) => x.isNotEmpty).toList();
    final status = [look.label, if (item.attempt > 1) '↪ ${l.promiseAttempt(f.num(item.attempt))}', if (item.queued) l.statusQueued].join(' · ');
    return Semantics(
      container: true,
      label: [title, status, ...lines].join(', '),
      excludeSemantics: true,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: Sizes.minTarget),
        // A ledger row: the promised day on the left with its stamp, the amount in its column on the right, then
        // who and what was paid as meta lines.
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: dense ? Space.s12 : Space.s16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(crossAxisAlignment: CrossAxisAlignment.baseline, textBaseline: TextBaseline.alphabetic, children: [
              Expanded(
                child: Text(item.promisedDate.isEmpty ? '—' : f.date(item.promisedDate), style: AppTheme.tabular(t.bodyLarge!).copyWith(fontWeight: FontWeight.w600), maxLines: 1, overflow: TextOverflow.ellipsis),
              ),
              const SizedBox(width: Space.s8),
              MoneyText(item.amountPoisha, style: t.titleMedium),
            ]),
            const SizedBox(height: Space.s4),
            DecoratedBox(
              decoration: BoxDecoration(color: look.style.bg, borderRadius: Radii.brSm),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: Space.s8, vertical: Space.s2),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  Icon(look.icon, size: 16, color: look.style.fg),
                  const SizedBox(width: Space.s4),
                  Flexible(child: Text(status, style: t.labelMedium!.copyWith(color: look.style.fg), maxLines: 2, overflow: TextOverflow.ellipsis)),
                ]),
              ),
            ),
            if (lines.isNotEmpty) const SizedBox(height: Space.s4),
            for (final x in lines) Text(x, style: t.bodySmall!.copyWith(color: cs.onSurfaceVariant)),
          ]),
        ),
      ),
    );
  }
}

/// The full promise history of one customer (FR-M-086): the server's pages (online, `GET /promises?customerId=`,
/// newest first, "আরও দেখুন" for the next page), merged with what this phone knows, so it also shows offline with
/// a banner that says the list may not be complete.
class PromiseHistoryScreen extends ConsumerStatefulWidget {
  const PromiseHistoryScreen({super.key, required this.customerId});
  final String customerId;
  @override
  ConsumerState<PromiseHistoryScreen> createState() => _PromiseHistoryScreenState();
}

class _PromiseHistoryScreenState extends ConsumerState<PromiseHistoryScreen> {
  final _server = <PromiseHistoryItem>[];
  String? _cursor;
  bool _loading = true;
  bool _loaded = false;
  HistoryError? _error;

  @override
  void initState() {
    super.initState();
    _load(first: true);
  }

  Future<void> _load({required bool first}) async {
    setState(() => _loading = true);
    final (page, err) = await ref.read(promiseHistoryServiceProvider).page(widget.customerId, cursor: first ? null : _cursor);
    if (!mounted) return;
    setState(() {
      _loading = false;
      _error = err;
      if (page != null) {
        if (first) _server.clear();
        _server.addAll(page.items);
        _cursor = page.nextCursor;
        _loaded = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final c = ref.watch(customerProvider(widget.customerId)).value;
    final local = ref.watch(localPromiseHistoryProvider(widget.customerId)).value ?? const <PromiseHistoryItem>[];
    final items = mergeHistory(_server, knownPromises(local, c?.promiseCycle ?? PromiseCycle.none));
    final lang = Localizations.localeOf(context).languageCode;
    const rule = Divider(height: 1, indent: Space.screen, endIndent: Space.screen);
    return Scaffold(
      appBar: paperAppBar(context),
      body: PullToRefresh(
        onRefresh: () => _load(first: true),
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.only(bottom: Space.s48),
          children: [
            // The member as the kicker, the book's name as the title, where they stand as the stamp under it.
            PageHead(
              kicker: c?.nameOf(lang),
              title: l.promiseHistoryTitle,
              below: c == null
                  ? null
                  : Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(monthSummaryText(l, ref.watch(fmtProvider), c.promiseCycle.monthOn(ref.watch(todayProvider))), style: t.bodyMedium!.copyWith(color: cs.onSurfaceVariant)),
                      const SizedBox(height: Space.s8),
                      PromiseCycleMark(customer: c),
                    ]),
            ),
            if (_error != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(Space.screen, 0, Space.screen, Space.s16),
                child: InfoBanner(
                  icon: _error == HistoryError.offline ? AloIcons.cloud_off_rounded : AloIcons.error_outline_rounded,
                  tone: BannerTone.warning,
                  text: switch (_error!) {
                    HistoryError.offline => l.promiseHistoryOffline,
                    HistoryError.notFound => l.promiseHistoryNotFound,
                    HistoryError.failed => l.promiseHistoryFailed,
                  },
                ),
              ),
            if (items.isEmpty && _loading)
              const LedgerSkeleton()
            else if (items.isEmpty)
              EmptyState(icon: AloIcons.handshake_outlined, title: l.promiseHistoryEmpty, body: '')
            else ...[
              Padding(padding: const EdgeInsets.symmetric(horizontal: Space.screen), child: Container(height: 1.5, color: cs.onSurface)),
              for (var i = 0; i < items.length; i++) ...[
                if (i > 0) rule,
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: Space.screen),
                  child: PromiseHistoryTile(key: ValueKey('promise-history-${items[i].id}'), item: items[i], branchCode: c?.row.branchCode),
                ),
              ],
              rule,
            ],
            if (_loaded && _cursor != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(Space.screen, Space.s16, Space.screen, 0),
                child: OutlinedButton.icon(
                  key: const Key('promise-history-more'),
                  style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(Sizes.minTarget)),
                  onPressed: _loading ? null : () => _load(first: false),
                  icon: _loading ? const SizedBox.square(dimension: Space.s20, child: CircularProgressIndicator(strokeWidth: 2.5)) : const Icon(AloIcons.expand_more_rounded),
                  label: Text(l.promiseHistoryMore),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

String _person(PersonRef p) => p.branchCode == null ? p.name : '${p.name} · ${p.branchCode}';
