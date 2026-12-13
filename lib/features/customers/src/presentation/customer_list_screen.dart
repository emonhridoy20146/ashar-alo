import 'package:ashar_alo/core/theme/alo_icons.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/providers.dart';
import '../../../../core/settings/ui_prefs.dart';
import '../../../../core/sync/sync_engine.dart';
import '../../../../core/theme/tokens.dart';
import '../../../../core/ui/chips.dart';
import '../../../../core/ui/common.dart';
import '../../../../core/ui/sync_progress.dart';
import '../../../../core/ui/erp_freshness.dart';
import '../../../../l10n/app_localizations.dart';
import '../customer_providers.dart';
import '../domain/customer.dart';
import 'customer_work_row.dart';
import 'samity_ui.dart';

String filterLabel(AppLocalizations l, CustomerFilter f) => switch (f) {
      CustomerFilter.all => l.filterAll,
      CustomerFilter.dueToday => l.filterDueToday,
      CustomerFilter.overdue => l.filterOverdue,
      CustomerFilter.promisedToday => l.filterPromisedToday,
      CustomerFilter.paidThisMonth => l.filterPaidThisMonth,
      CustomerFilter.notPaidThisMonth => l.filterNotPaidThisMonth,
      CustomerFilter.mine => l.filterMine,
      CustomerFilter.badSuggested => l.filterBadSuggested,
      CustomerFilter.tagged => l.filterTagged,
      CustomerFilter.noPin => l.filterNoPin,
    };

String kindFilterLabel(AppLocalizations l, InvoiceKind k) => switch (k) {
      InvoiceKind.installment => l.filterInstallment,
      InvoiceKind.credit => l.filterCredit,
      InvoiceKind.cash => l.kindCash,
    };

String sortLabel(AppLocalizations l, CustomerSort s) => switch (s) {
      CustomerSort.distance => l.sortDistance,
      CustomerSort.daysOverdue => l.sortDaysOverdue,
      CustomerSort.amount => l.sortAmount,
      CustomerSort.name => l.sortName,
    };

class CustomerListScreen extends ConsumerStatefulWidget {
  const CustomerListScreen({super.key});
  @override
  ConsumerState<CustomerListScreen> createState() => _CustomerListScreenState();
}

class _CustomerListScreenState extends ConsumerState<CustomerListScreen> {
  late final TextEditingController _q = TextEditingController(text: ref.read(customerSearchProvider));

  /// The search field's focus: while it has the keyboard, the big title steps aside so a small phone still shows
  /// results above the keyboard.
  final _searchFocus = FocusNode();

  @override
  void initState() {
    super.initState();
    _searchFocus.addListener(() => setState(() {}));
    // Owner request 2026-11-19: opening the tab with no customer on the phone loads them, no tap needed.
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final all = await ref.read(allCustomersProvider.future);
      if (!mounted || all.isNotEmpty) return;
      final engine = ref.read(syncEngineProvider);
      if (!engine.current.running) await engine.syncNow();
    });
  }

  @override
  void dispose() {
    _q.dispose();
    _searchFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final f = ref.watch(fmtProvider);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final filter = ref.watch(customerFilterProvider);
    final kind = ref.watch(customerKindFilterProvider);
    final sort = ref.watch(customerSortProvider);
    final list = ref.watch(filteredCustomersProvider);
    final all = ref.watch(allCustomersProvider).value ?? const [];
    final today = ref.watch(todayProvider);
    final me = ref.watch(myCustomerUserIdProvider);
    // The chip numbers follow the branch picked in the top bar, like the list.
    final shown = ref.watch(branchCustomersProvider).value ?? const <Customer>[];
    final paid = ref.watch(paidThisMonthProvider).value ?? const <String, int>{};
    final invoices = ref.watch(branchInvoiceTotalsProvider);
    // Each chip's number is what tapping it would show: the two chip groups combine with AND (FR-M-066).
    int countFor(CustomerFilter x) =>
        shown.where((c) => matchesKind(c, kind) && matchesFilter(c, x, today: today, myUserId: me, paidThisMonth: paid)).length;
    int countKind(InvoiceKind k) =>
        shown.where((c) => matchesKind(c, k) && matchesFilter(c, filter, today: today, myUserId: me, paidThisMonth: paid)).length;
    // Since 1.19.0 the list holds the whole branch: "Mine" appears once someone else's customers are on the phone.
    final showMine = all.any((c) => c.isOthers(me));
    final sync = ref.watch(syncStatusProvider).value ?? ref.read(syncEngineProvider).current;
    // FR-M-032: the list is filled by sync; pull down or the reload button asks for it now (2026-11-19 owner request).
    // FR-M-088: and the server reads the ERP first, then a short line says how fresh the data is.
    Future<void> reload() => freshPullFromGesture(context, ref);

    final count = l.customersCount(f.num(list.value?.length ?? 0));
    final typing = _searchFocus.hasFocus;
    return Scaffold(
      body: Column(
        children: [
          // Root header (design guide §2.6): the count as a kicker, the title in Anek on the paper, and list ⇄ map.
          Padding(
            padding: const EdgeInsets.fromLTRB(Space.screen, 0, Space.s8, 0),
            child: Row(
              children: [
                // FR-M-052: how many invoices the customers in view have (the picked branch or all my branches), as on the customer page.
                Expanded(
                  child: Text(
                    invoices.total > 0 ? '$count · ${l.monthInvoices(f.num(invoices.total), f.num(invoices.open))}' : count,
                    key: const Key('customers-count-line'),
                    style: t.labelLarge!.copyWith(color: cs.onSurfaceVariant),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                IconButton(tooltip: l.customersReload, icon: const Icon(AloIcons.refresh_rounded), onPressed: sync.running ? null : reload),
                const SyncChip(),
                const SizedBox(width: Space.s8),
              ],
            ),
          ),
          // Same slot either way, so the search field below keeps its state and focus.
          typing ? const SizedBox.shrink() : Padding(
            padding: const EdgeInsets.fromLTRB(Space.screen, 0, Space.screen, Space.s4),
            child: Row(
              children: [
                Expanded(child: Semantics(header: true, child: Text(l.customersTitle, style: t.headlineLarge, maxLines: 1, overflow: TextOverflow.ellipsis))),
                const SizedBox(width: Space.s8),
                // The map is no longer a dock tab (design guide §3): it opens from here.
                _ViewToggle(onMap: () => context.go('/map')),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(Space.screen, 0, Space.screen, Space.s8),
            child: TextField(
              focusNode: _searchFocus,
              controller: _q,
              onChanged: (v) => ref.read(customerSearchProvider.notifier).state = v,
              style: t.bodyLarge,
              decoration: InputDecoration(
                hintText: l.customersSearch,
                prefixIcon: const Icon(AloIcons.search_rounded),
                suffixIcon: _q.text.isEmpty
                    ? null
                    : IconButton(
                        tooltip: l.keypadClear,
                        icon: const Icon(AloIcons.close_rounded),
                        onPressed: () {
                          _q.clear();
                          ref.read(customerSearchProvider.notifier).state = '';
                        },
                      ),
              ),
            ),
          ),
          SizedBox(
            height: 56,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: Space.screen, vertical: Space.s4),
              children: [
                // FR-MF-230: the samity picker comes first; hidden when the user has one samity or none.
                const SamityFilterChip(),
                // FR-M-066 (owner request 2026-11-23): invoice type first in the same row, then a divider, then the
                // status chips. One type at a time; tapping the picked one again clears it. The groups combine with AND.
                for (final k in filterableKinds)
                  Padding(
                    padding: const EdgeInsets.only(right: Space.s8),
                    child: FilterChip(
                      key: ValueKey('kind-filter-${k.name}'),
                      selected: kind == k,
                      showCheckmark: false,
                      avatar: Icon(k == InvoiceKind.credit ? AloIcons.receipt_long_rounded : AloIcons.event_repeat_rounded, size: 18),
                      label: Text('${kindFilterLabel(l, k)} ${f.num(countKind(k))}'),
                      onSelected: (_) => ref.read(customerKindFilterProvider.notifier).state = kind == k ? null : k,
                    ),
                  ),
                if (filterableKinds.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(right: Space.s8),
                  child: VerticalDivider(width: Space.s8, indent: Space.s8, endIndent: Space.s8, color: cs.outlineVariant),
                ),
                for (final x in CustomerFilter.values.where((x) => x != CustomerFilter.mine || showMine))
                  Padding(
                    padding: const EdgeInsets.only(right: Space.s8),
                    child: FilterChip(
                      key: ValueKey('filter-${x.name}'),
                      selected: filter == x,
                      showCheckmark: false,
                      label: Text(x == CustomerFilter.all ? filterLabel(l, x) : '${filterLabel(l, x)} ${f.num(countFor(x))}'),
                      onSelected: (_) => ref.read(customerFilterProvider.notifier).state = x,
                    ),
                  ),
              ],
            ),
          ),
          // The head of the ledger: a rule across the page and, at its end, the order of the rows.
          Padding(
            padding: const EdgeInsets.only(left: Space.screen, right: Space.s8),
            child: Row(
              children: [
                Expanded(child: Container(height: 1, color: cs.outlineVariant)),
                PopupMenuButton<CustomerSort>(
                  initialValue: sort,
                  onSelected: (s) => ref.read(customerSortProvider.notifier).state = s,
                  itemBuilder: (_) => [for (final s in CustomerSort.values) PopupMenuItem(value: s, child: Text(sortLabel(l, s)))],
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(minHeight: Sizes.minTarget),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: Space.s12),
                      child: Row(mainAxisSize: MainAxisSize.min, children: [
                        Icon(AloIcons.swap_vert_rounded, size: 20, color: cs.primary),
                        const SizedBox(width: Space.s4),
                        Text(sortLabel(l, sort), style: t.labelLarge!.copyWith(color: cs.primary)),
                      ]),
                    ),
                  ),
                ),
              ],
            ),
          ),
          // While the branch is still downloading, say so above the rows that have arrived (owner request 2026-11-19).
          if (sync.phase == SyncPhase.bootstrapping && all.isNotEmpty) _StillLoading(count: f.num(all.length), progress: sync.bootstrapProgress),
          Expanded(
            child: RefreshIndicator(
              onRefresh: reload,
              child: list.when(
                loading: () => const _RowSkeleton(),
                error: (e, _) => _Scrollable(child: EmptyState(icon: AloIcons.error_outline_rounded, title: l.errorGeneric, body: '')),
                data: (items) => items.isEmpty
                    ? _Scrollable(
                        child: all.isEmpty
                            ? _NothingYet(sync: sync, onReload: reload)
                            : EmptyState(icon: AloIcons.person_search_rounded, title: l.customersEmpty, body: l.customersEmptyBody),
                      )
                    : ListView.separated(
                        physics: const AlwaysScrollableScrollPhysics(),
                        // Room for the floating dock.
                        padding: const EdgeInsets.only(bottom: Sizes.dock + Space.s48),
                        itemCount: items.length,
                        separatorBuilder: (_, _) => const Divider(indent: Space.s16, endIndent: Space.s16, height: 1),
                        // Owner request 2026-11-23: the Home row layout, with an arrow to the details page instead of Collect.
                        itemBuilder: (_, i) => CustomerWorkRow(
                          key: ValueKey('customer-row-${items[i].id}'),
                          customer: items[i],
                          listDetails: true,
                          onTap: () => context.push('/customers/${items[i].id}'),
                          action: const OpenDetailsArrow(key: Key('open-details-arrow')),
                        ),
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// "তালিকা | ম্যাপ" at the top right of the header: the list is this page, the map opens the map page.
class _ViewToggle extends StatelessWidget {
  const _ViewToggle({required this.onMap});
  final VoidCallback onMap;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    // On a narrow phone with large text the words alone must fit beside the title.
    final icons = MediaQuery.sizeOf(context).width >= 400 && MediaQuery.textScalerOf(context).scale(10) <= 11.5;
    Widget seg({required Key key, required String label, required IconData icon, required bool on, VoidCallback? onTap}) => Semantics(
          button: true,
          selected: on,
          label: label,
          excludeSemantics: true,
          child: Material(
            key: key,
            color: on ? cs.primary : Colors.transparent,
            shape: const StadiumBorder(),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: onTap,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: Space.s12),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  if (icons) ...[Icon(icon, size: 18, color: on ? cs.onPrimary : cs.onSurfaceVariant), const SizedBox(width: Space.s4)],
                  Text(label, style: t.labelLarge!.copyWith(color: on ? cs.onPrimary : cs.onSurface), maxLines: 1),
                ]),
              ),
            ),
          ),
        );
    return Container(
      key: const Key('cust2-view-toggle'),
      constraints: const BoxConstraints(minHeight: Sizes.minTarget),
      padding: const EdgeInsets.all(Space.s4),
      decoration: BoxDecoration(color: cs.surfaceContainerHigh, borderRadius: const BorderRadius.all(Radius.circular(Radii.full))),
      child: IntrinsicHeight(
        child: Row(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          seg(key: const Key('cust2-view-list'), label: l.cust2ViewList, icon: AloIcons.view_list_rounded, on: true),
          seg(key: const Key('cust2-view-map'), label: l.mapViewMap, icon: AloIcons.map_outlined, on: false, onTap: onMap),
        ]),
      ),
    );
  }
}

/// Ledger-row skeletons while the list is read from the phone (no spinner in the middle of a blank page).
class _RowSkeleton extends StatelessWidget {
  const _RowSkeleton();

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    Widget bar(double w, double h) => Container(width: w, height: h, decoration: BoxDecoration(color: cs.surfaceContainerHigh, borderRadius: Radii.brSm));
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: Space.screen),
      children: [
        for (var i = 0; i < 4; i++) ...[
          Padding(
            padding: const EdgeInsets.symmetric(vertical: Space.s20),
            child: Row(children: [Expanded(child: Align(alignment: AlignmentDirectional.centerStart, child: bar(160, 16))), bar(72, 16)]),
          ),
          const Divider(height: 1),
        ],
      ],
    );
  }
}

/// Lets pull-to-refresh work on an empty list.
class _Scrollable extends StatelessWidget {
  const _Scrollable({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
        builder: (context, c) => ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          children: [ConstrainedBox(constraints: BoxConstraints(minHeight: c.maxHeight), child: Center(child: child))],
        ),
      );
}

/// No customer on the phone at all: say whether the first load is running, failed, or not started, and offer a reload.
class _NothingYet extends StatelessWidget {
  const _NothingYet({required this.sync, required this.onReload});
  final SyncStatus sync;
  final Future<void> Function() onReload;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    if (sync.phase == SyncPhase.bootstrapping) {
      return EmptyState(
        icon: AloIcons.cloud_download_rounded,
        title: l.customersLoading,
        body: l.customersLoadingBody,
        // FR-M-094: the same progress as the first download.
        action: SizedBox(width: 280, child: SyncProgressView(progress: sync.bootstrap ?? const BootstrapProgress(), compact: true)),
      );
    }
    final button = FilledButton.icon(onPressed: sync.running ? null : onReload, icon: const Icon(AloIcons.refresh_rounded), label: Text(l.customersReload));
    final code = sync.lastErrorCode;
    return code != null
        ? EmptyState(icon: AloIcons.cloud_off_rounded, title: l.customersLoadFailed, body: l.customersLoadFailedBody(code), action: button)
        : EmptyState(icon: AloIcons.person_search_rounded, title: l.customersNone, body: l.customersNoneBody, action: button);
  }
}

/// Thin banner while the first load (or a reload) is still bringing customers in.
class _StillLoading extends StatelessWidget {
  const _StillLoading({required this.count, required this.progress});
  final String count;
  final double? progress;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final cs = Theme.of(context).colorScheme;
    return Semantics(
      liveRegion: true,
      child: Container(
        margin: const EdgeInsets.fromLTRB(Space.screen, 0, Space.screen, Space.s8),
        decoration: BoxDecoration(color: cs.secondaryContainer, borderRadius: Radii.brLg),
        padding: const EdgeInsets.fromLTRB(Space.s12, Space.s8, Space.s12, Space.s12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              SizedBox.square(dimension: 16, child: CircularProgressIndicator(strokeWidth: 2, color: cs.onSecondaryContainer)),
              const SizedBox(width: Space.s8),
              Expanded(child: Text(l.customersLoadingCount(count), style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: cs.onSecondaryContainer))),
            ]),
            const SizedBox(height: Space.s8),
            LinearProgressIndicator(value: progress),
          ],
        ),
      ),
    );
  }
}
