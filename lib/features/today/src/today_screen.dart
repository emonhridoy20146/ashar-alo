import 'package:ashar_alo/core/theme/alo_icons.dart';
import 'package:flutter/rendering.dart' show RenderShiftedBox, BoxParentData;
import 'package:flutter/rendering.dart' show OverflowBoxFit;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/feature/feature_manifest.dart';
import '../../../core/permissions/permission_service.dart';
import '../../../core/providers.dart';
import '../../../core/settings/ui_prefs.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/status_colors.dart';
import '../../../core/theme/tag_colors.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/ui/sync_progress.dart';
import '../../../core/ui/chips.dart';
import '../../../core/ui/common.dart';
import '../../../core/ui/erp_freshness.dart';
import '../../../core/ui/expand_hint.dart';
import '../../../core/ui/money_text.dart';
import '../../../core/ui/sunrise.dart';
import '../../../l10n/app_localizations.dart';
import '../../attendance/attendance.dart';
import '../../auth/auth.dart';
import '../../collections/collections.dart';
import '../../customers/customers.dart';
import '../../visits/visits.dart';
import 'home_work.dart';

/// How many overdue customers the "All" list shows before "N more".
const todayOverdueLimit = 8;

String greetingFor(AppLocalizations l, int dhakaHour, String name) =>
    dhakaHour < 12 ? l.greetingMorning(name) : (dhakaHour < 17 ? l.greetingAfternoon(name) : l.greetingEvening(name));

/// Today (FR-M-004, FR-M-005). Home v2 (owner request 2026-11-26, design guide §5.1, `docs/design/home-settings-v2.md`):
/// header (greeting, date, sync) → summary card (today's collection and the three work counts) → duty → what is
/// wrong or waiting (alerts) → the quick-action grid → the features' cards → the work list with its filter
/// chips. A filter shows only that list; All keeps the three sections in priority order. Skeleton rows while
/// loading, a calm card when a list is empty.
class TodayScreen extends ConsumerStatefulWidget {
  const TodayScreen({super.key});

  @override
  ConsumerState<TodayScreen> createState() => _TodayScreenState();
}

class _TodayScreenState extends ConsumerState<TodayScreen> {
  final _listKey = GlobalKey(debugLabel: 'today-work-list');

  /// A count in the summary card, "N more" and "show all" pick a filter and bring the work list up.
  void _show(HomeFilter f) {
    ref.read(homeFilterProvider.notifier).pick(f);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final ctx = _listKey.currentContext;
      if (!mounted || ctx == null) return;
      final reduce = MediaQuery.disableAnimationsOf(context);
      Scrollable.ensureVisible(ctx, duration: reduce ? Duration.zero : Motion.slow, curve: Motion.standard);
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final access = ref.watch(accessProvider);
    ref.watch(minuteTickerProvider);
    final work = ref.watch(homeWorkProvider);
    final filters = ref.watch(homeFiltersProvider);
    final picked = ref.watch(homeFilterProvider);
    // A filter that is no longer offered (its module was turned off) falls back to All.
    final filter = filters.contains(picked) ? picked : HomeFilter.all;
    final cards = [
      for (final m in ref.watch(featureManifestsProvider))
        if (access.flag(m.flag))
          for (final c in m.todayCards)
            if (c.permission == null || access.can(c.permission!)) c,
    ]..sort((a, b) => a.order.compareTo(b.order));
    final canCollect = access.flag('module.collections') && access.can(Perm.collectionRecord);

    return Scaffold(
      // Owner request 2026-11-23: no floating Collect button; each row has its own Collect.
      body: RefreshIndicator(
        // FR-M-088: the pull asks the server to read the ERP first and ends with a short result line.
        onRefresh: () => freshPullFromGesture(context, ref),
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            const SliverToBoxAdapter(child: _HomeHeader()),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(Space.screen, 0, Space.screen, 0),
              sliver: SliverList.list(children: [
                _ProgressCard(
                  priorities: work.value?.priorities,
                  // FR-M-086: the broken-promise count, while promises are on for this user (its filter is offered).
                  broken: filters.contains(HomeFilter.brokenPromise) ? work.value?.brokenPromise.length : null,
                  onKpi: _show,
                ),
                if (ref.watch(attendanceShownProvider)) const _Gap(child: DutyCard()),
                // v2: what is wrong or waiting comes before the shortcuts, so nine tiles never push it under the fold.
                for (final c in cards)
                  if (c.alert) _Gap(child: c.builder(context)),
                const _Gap(child: _QuickGrid()),
                for (final c in cards)
                  if (!c.alert) _Gap(child: c.builder(context)),
              ]),
            ),
            SliverToBoxAdapter(child: KeyedSubtree(key: _listKey, child: const _WorkListTitle())),
            ...work.when(
              loading: () => [const SliverToBoxAdapter(child: _WorkSkeleton())],
              error: (_, _) => [
                SliverToBoxAdapter(child: _CalmCard(child: EmptyState(icon: AloIcons.error_outline_rounded, title: l.errorGeneric, body: ''))),
              ],
              data: (w) => [
                SliverPersistentHeader(
                  pinned: true,
                  delegate: _FilterBarDelegate(background: Theme.of(context).scaffoldBackgroundColor, child: _FilterBar(filters: filters, picked: filter, work: w)),
                ),
                ..._list(context, w, filter, canCollect),
              ],
            ),
            // Room for the floating dock.
            const SliverToBoxAdapter(child: SizedBox(height: Sizes.dock + Space.s48)),
          ],
        ),
      ),
    );
  }

  /// All: the three sections in priority order, overdue cut at [todayOverdueLimit]. A filter: only that list, whole.
  List<Widget> _list(BuildContext context, HomeWork w, HomeFilter filter, bool canCollect) {
    final l = AppLocalizations.of(context);
    if (filter == HomeFilter.all) {
      final p = w.priorities;
      if (p.isEmpty) {
        return [SliverToBoxAdapter(child: _CalmCard(child: EmptyState(icon: AloIcons.task_alt_rounded, title: l.todayAllDone, body: l.todayAllDoneBody)))];
      }
      return [
        ..._section(context, HomeFilter.promised, p.promised, canCollect),
        ..._section(context, HomeFilter.due, p.due, canCollect),
        ..._section(context, HomeFilter.overdue, p.overdue.take(todayOverdueLimit).toList(), canCollect, total: p.overdue.length),
        if (p.overdue.length > todayOverdueLimit)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(Space.screen, Space.s8, Space.screen, 0),
              child: OutlinedButton.icon(
                key: const Key('today-more'),
                onPressed: () => _show(HomeFilter.overdue),
                icon: const Icon(AloIcons.arrow_forward_rounded),
                label: Text(l.todayMore(ref.read(fmtProvider).num(p.overdue.length - todayOverdueLimit))),
              ),
            ),
          ),
      ];
    }
    final list = w.listOf(filter);
    if (list.isEmpty) {
      return [
        SliverToBoxAdapter(
          child: _CalmCard(
            child: EmptyState(
              icon: AloIcons.inbox_rounded,
              title: l.homeFilterEmpty,
              body: l.homeFilterEmptyBody,
              action: TextButton(key: const Key('home-filter-show-all'), onPressed: () => _show(HomeFilter.all), child: Text(l.homeFilterShowAll)),
            ),
          ),
        ),
      ];
    }
    return _section(context, filter, list, canCollect);
  }

  List<Widget> _section(BuildContext context, HomeFilter group, List<Customer> list, bool canCollect, {int? total}) {
    if (list.isEmpty) return const [];
    final look = _lookOf(context, group);
    return [
      SliverToBoxAdapter(child: _ToneHeader(title: look.title, icon: look.icon, count: total ?? list.length, style: look.style)),
      SliverPadding(
        padding: const EdgeInsets.symmetric(horizontal: Space.screen),
        sliver: _RowsCard(customers: list, canCollect: canCollect),
      ),
    ];
  }
}

/// How one list of the work list looks: its chip word, its section title, its icon and tone.
typedef _Look = ({String chip, String title, IconData icon, StatusStyle style});

_Look _lookOf(BuildContext context, HomeFilter f) {
  final l = AppLocalizations.of(context);
  final cs = Theme.of(context).colorScheme;
  final st = context.statusColors;
  return switch (f) {
    HomeFilter.all => (chip: l.filterAll, title: l.homeWorkListTitle, icon: AloIcons.checklist_rounded, style: StatusStyle(fg: cs.onSurfaceVariant, bg: cs.surfaceContainerHigh)),
    HomeFilter.promised => (chip: l.todayPromisedSection, title: l.todayPromisedSection, icon: AloIcons.handshake_rounded, style: st.of(AppStatus.promised)),
    HomeFilter.due => (chip: l.todayDueSection, title: l.todayDueSection, icon: AloIcons.event_available_rounded, style: st.of(AppStatus.dueToday)),
    HomeFilter.overdue => (chip: l.filterOverdue, title: l.todayOverdueSection, icon: AloIcons.near_me_rounded, style: st.of(AppStatus.overdue)),
    HomeFilter.badTag => (chip: l.tagKindOther, title: l.tagKindOther, icon: AloIcons.flag_rounded, style: context.tagColors.of(TagKind.other)),
    HomeFilter.brokenPromise => (chip: l.homeFilterBroken, title: l.homeFilterBroken, icon: AloIcons.heart_broken_rounded, style: context.semanticColors.danger),
  };
}

/// The filter chips (FR-M-082): one choice, each with the number of rows it shows; the two lenses sit after a
/// divider. Scrolls sideways; every chip is a 48 dp target.
class _FilterBar extends ConsumerStatefulWidget {
  const _FilterBar({required this.filters, required this.picked, required this.work});
  final List<HomeFilter> filters;
  final HomeFilter picked;
  final HomeWork work;

  @override
  ConsumerState<_FilterBar> createState() => _FilterBarState();
}

class _FilterBarState extends ConsumerState<_FilterBar> {
  final _scroll = ScrollController();
  final _chipKeys = {for (final x in HomeFilter.values) x: GlobalKey(debugLabel: 'home-filter-${x.name}')};

  @override
  void initState() {
    super.initState();
    _reveal(animate: false);
  }

  @override
  void didUpdateWidget(_FilterBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.picked != widget.picked) _reveal(animate: true);
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  /// The picked chip is always in sight: a count in the summary card, "N more" or the choice kept for the
  /// session can pick one that sits past the edge. Only the chip row moves, never the page.
  void _reveal({required bool animate}) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_scroll.hasClients) return;
      final chip = _chipKeys[widget.picked]?.currentContext?.findRenderObject();
      if (chip == null) return;
      final still = !animate || MediaQuery.disableAnimationsOf(context);
      _scroll.position.ensureVisible(chip, alignment: 0.5, duration: still ? Duration.zero : Motion.fast, curve: Motion.standard);
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final f = ref.watch(fmtProvider);
    final filters = widget.filters, picked = widget.picked, work = widget.work;
    return Semantics(
      container: true,
      label: AppLocalizations.of(context).homeFiltersA11y,
      // A Row, not a lazy list: there are at most six chips, and TalkBack must reach the ones past the edge.
      child: SingleChildScrollView(
        key: const Key('home-filters'),
        controller: _scroll,
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: Space.screen, vertical: Space.s4),
        child: Row(children: [
          for (final x in filters) ...[
            if (x == HomeFilter.badTag)
              Padding(
                padding: const EdgeInsets.only(right: Space.s8),
                child: VerticalDivider(width: Space.s8, indent: Space.s8, endIndent: Space.s8, color: cs.outlineVariant),
              ),
            Padding(
              key: _chipKeys[x],
              padding: const EdgeInsets.only(right: Space.s8),
              child: Builder(builder: (context) {
                final look = _lookOf(context, x);
                final on = x == picked;
                return FilterChip(
                  key: ValueKey('home-filter-${x.name}'),
                  selected: on,
                  showCheckmark: false,
                  avatar: Icon(look.icon, size: 18, color: on ? cs.onPrimaryContainer : look.style.fg),
                  label: Text.rich(TextSpan(children: [
                    TextSpan(text: look.chip),
                    TextSpan(text: '  ${f.num(work.count(x))}', style: AppTheme.tabular(t.labelMedium!).copyWith(fontWeight: FontWeight.w700)),
                  ])),
                  onSelected: (_) => ref.read(homeFilterProvider.notifier).pick(x),
                );
              }),
            ),
          ],
        ]),
      ),
    );
  }
}

/// Keeps the filter chips under the top bar while the list scrolls; a hairline shows once rows pass under it.
class _FilterBarDelegate extends SliverPersistentHeaderDelegate {
  _FilterBarDelegate({required this.background, required this.child});
  final Color background;
  final Widget child;

  static const _height = Sizes.minTarget + Space.s8;

  @override
  double get minExtent => _height;
  @override
  double get maxExtent => _height;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) => Material(
        color: background,
        child: DecoratedBox(
          position: DecorationPosition.foreground,
          decoration: BoxDecoration(border: Border(bottom: BorderSide(color: overlapsContent ? Theme.of(context).colorScheme.outlineVariant : Colors.transparent))),
          child: child,
        ),
      );

  @override
  bool shouldRebuild(_FilterBarDelegate oldDelegate) => oldDelegate.child != child || oldDelegate.background != background;
}

/// The rows of one list in the Home card style, built lazily: a filter can hold hundreds of customers and
/// only the rows on screen exist.
class _RowsCard extends StatelessWidget {
  const _RowsCard({required this.customers, required this.canCollect});
  final List<Customer> customers;
  final bool canCollect;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    const r = Radius.circular(Radii.xl);
    return DecoratedSliver(
      decoration: BoxDecoration(
        color: cs.surface,
        borderRadius: Radii.brXl,
        border: Border.all(color: cs.outlineVariant),
      ),
      sliver: SliverList.separated(
        itemCount: customers.length,
        // Two frames in a row are already apart: a line between them would be one line too many.
        separatorBuilder: (_, i) => customers[i].badTag != null && customers[i + 1].badTag != null
            ? const SizedBox.shrink()
            : const Divider(height: 1, indent: Space.s16, endIndent: Space.s16),
        itemBuilder: (context, i) {
          final c = customers[i];
          final row = Material(
            type: MaterialType.transparency,
            child: CustomerWorkRow(
              key: ValueKey('home-row-${c.id}'),
              customer: c,
              onTap: () => context.push('/customers/${c.id}'),
              action: canCollect ? _QuickCollect(customerId: c.id) : null,
            ),
          );
          final first = i == 0, last = i == customers.length - 1;
          // The ripple of the first and last row follows the card's corners.
          return first || last ? ClipRRect(borderRadius: BorderRadius.vertical(top: first ? r : Radius.zero, bottom: last ? r : Radius.zero), child: row) : row;
        },
      ),
    );
  }
}

/// Greeting, date and sync state; the greeting may wrap at large text sizes instead of being cut.
class _HomeHeader extends ConsumerWidget {
  const _HomeHeader();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final f = ref.watch(fmtProvider);
    final lang = Localizations.localeOf(context).languageCode;
    final user = ref.watch(sessionProvider).user;
    ref.watch(minuteTickerProvider); // the ERP line's age moves on by itself
    final now = ref.watch(clockProvider).nowDhaka();
    final name = user?.name.of(lang).split(' ').first ?? '';
    // The date as a kicker, then the greeting as the page's headline (Anek), straight on the paper.
    return Padding(
      padding: const EdgeInsets.fromLTRB(Space.screen, Space.s12, Space.s12, Space.s8),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(f.date(ref.watch(todayProvider), withYear: true), style: t.labelLarge!.copyWith(color: cs.onSurfaceVariant), maxLines: 1, overflow: TextOverflow.ellipsis),
              Semantics(
                header: true,
                child: Text(greetingFor(l, now.hour, name), style: t.headlineMedium, maxLines: 2, overflow: TextOverflow.ellipsis),
              ),
              // FR-M-088: when the office last read the ERP, quietly under the greeting.
              ErpUpdatedLine(now: ref.watch(clockProvider).nowUtc()),
            ]),
          ),
          const SizedBox(width: Space.s8),
          Padding(padding: const EdgeInsets.only(top: Space.s4, right: Space.s8), child: SyncChip(onTap: () => context.push('/sync'))),
        ]),
        // Owner report 2026-12-03: the first download continues here after its first page.
        const Padding(padding: EdgeInsets.only(right: Space.s4), child: SnapshotDownloadChip()),
      ]),
    );
  }
}

/// "Today's work list" over the sections.
class _WorkListTitle extends StatelessWidget {
  const _WorkListTitle();

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(Space.screen, Space.s32, Space.screen, 0),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Semantics(header: true, child: Text(l.homeWorkListTitle, style: t.titleLarge)),
        const SizedBox(height: Space.s2),
        Text(l.homeWorkListBody, style: t.bodyMedium!.copyWith(color: cs.onSurfaceVariant)),
      ]),
    );
  }
}

/// Section header: a toned icon square, the title and a toned count pill.
class _ToneHeader extends ConsumerWidget {
  const _ToneHeader({required this.title, required this.icon, required this.count, required this.style});
  final String title;
  final IconData icon;
  final int count;
  final StatusStyle style;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = Theme.of(context).textTheme;
    final n = ref.watch(fmtProvider).num(count);
    return Semantics(
      header: true,
      label: '$title, $n',
      excludeSemantics: true,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(Space.screen, Space.s20, Space.screen, Space.s12),
        // A ledger column head: the status mark, its name, the count, and a rule to the edge.
        child: Row(children: [
          Icon(icon, size: 20, color: style.fg),
          const SizedBox(width: Space.s8),
          Flexible(child: Text(title, style: t.titleMedium, maxLines: 2, overflow: TextOverflow.ellipsis)),
          const SizedBox(width: Space.s8),
          Text(n, style: AppTheme.tabular(t.titleMedium!).copyWith(color: style.fg)),
          const SizedBox(width: Space.s12),
          Expanded(child: Container(height: 1, color: Theme.of(context).colorScheme.outlineVariant)),
        ]),
      ),
    );
  }
}

/// The one sheet style of Home: paper, large corners, a hairline edge, no shadow.
class _SurfaceCard extends StatelessWidget {
  const _SurfaceCard({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: cs.surface,
        borderRadius: Radii.brXl,
        border: Border.all(color: cs.outlineVariant),
      ),
      child: ClipRRect(borderRadius: Radii.brXl, child: Material(type: MaterialType.transparency, child: child)),
    );
  }
}

/// An empty or error state inside the card style, so the page keeps its rhythm.
class _CalmCard extends StatelessWidget {
  const _CalmCard({required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(Space.screen, Space.s16, Space.screen, 0),
        child: _SurfaceCard(child: SizedBox(width: double.infinity, child: child)),
      );
}

/// Loading: three skeleton rows in the shape of the work rows (no spinner, no layout jump).
class _WorkSkeleton extends StatelessWidget {
  const _WorkSkeleton();

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    Widget bar(double w, double h) => Container(width: w, height: h, decoration: BoxDecoration(color: cs.surfaceContainerHigh, borderRadius: Radii.brSm));
    Widget row() => Padding(
          padding: const EdgeInsets.all(Space.s16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [Expanded(child: Align(alignment: AlignmentDirectional.centerStart, child: bar(160, 18))), bar(72, 18)]),
            const SizedBox(height: Space.s8),
            bar(120, 12),
            const SizedBox(height: Space.s12),
            Row(children: [
              for (var i = 0; i < 4; i++) ...[bar(Space.s32, Space.s32), const SizedBox(width: Space.s8)],
              const Spacer(),
              bar(96, Sizes.minTarget - Space.s8),
            ]),
          ]),
        );
    return Semantics(
      label: AppLocalizations.of(context).homeLoading,
      liveRegion: true,
      excludeSemantics: true,
      child: Padding(
        key: const Key('today-skeleton'),
        padding: const EdgeInsets.fromLTRB(Space.screen, Space.s20, Space.screen, 0),
        child: _SurfaceCard(
          child: Column(children: [
            for (var i = 0; i < 3; i++) ...[if (i > 0) const Divider(height: 1, indent: Space.s16, endIndent: Space.s16), row()],
          ]),
        ),
      ),
    );
  }
}

/// Top gap before an extension card that collapses when the card renders
/// nothing (e.g. no visit suggestion), so hidden cards leave no hole.
class _Gap extends SingleChildRenderObjectWidget {
  const _Gap({required Widget super.child});
  @override
  RenderObject createRenderObject(BuildContext context) => _RenderGap(Space.cardGap);
}

class _RenderGap extends RenderShiftedBox {
  _RenderGap(this.gap) : super(null);
  final double gap;

  @override
  void performLayout() {
    final c = child;
    if (c == null) {
      size = constraints.smallest;
      return;
    }
    c.layout(constraints.deflate(EdgeInsets.only(top: gap)), parentUsesSize: true);
    final shown = c.size.height > 0;
    (c.parentData! as BoxParentData).offset = Offset(0, shown ? gap : 0);
    size = constraints.constrain(Size(c.size.width, shown ? c.size.height + gap : 0));
  }
}

class _QuickCollect extends StatelessWidget {
  const _QuickCollect({required this.customerId});
  final String customerId;
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    // A button that looks like one (owner request 2026-11-23): tonal, icon and word, 48 dp high.
    // The money action wears the lamp (design guide §0.3 rule 2).
    final b = Theme.of(context).brightness;
    return FilledButton.icon(
      key: ValueKey('collect-$customerId'),
      style: FilledButton.styleFrom(
        minimumSize: const Size(0, Sizes.minTarget),
        padding: const EdgeInsets.symmetric(horizontal: Space.s16),
        backgroundColor: Lamp.tintOf(b),
        foregroundColor: b == Brightness.dark ? Lamp.dark : Lamp.ink,
      ),
      onPressed: () => context.push('/collect/$customerId'),
      icon: const Icon(AloIcons.payments_rounded),
      label: Text(l.actionCollect),
    );
  }
}

/// Quick actions (FR-M-083, design guide §5.1): the shortcuts features give through their manifests
/// (`quickActions`), as one card with full rows of three equal cells: nine, six or three. A feature that is
/// off, or that the user may not use, gives none, and the rest move up.
class _QuickGrid extends ConsumerWidget {
  const _QuickGrid();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final access = ref.watch(accessProvider);
    final all = [
      for (final m in ref.watch(featureManifestsProvider))
        if (access.flag(m.flag))
          for (final a in m.quickActions)
            if ((a.permission == null || access.can(a.permission!)) && (a.visible?.call(ref) ?? true)) a,
    ]..sort((a, b) => a.order.compareTo(b.order));
    if (all.isEmpty) return const SizedBox.shrink();
    // A strip that scrolls sideways, bleeding to both screen edges: shortcuts are a line of tokens, not a tile grid.
    return Semantics(
      container: true,
      label: AppLocalizations.of(context).quickActionsA11y,
      child: _Bleed(
        child: SingleChildScrollView(
          key: const Key('quick-grid'),
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: Space.screen),
          child: IntrinsicHeight(
            child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              for (final (i, a) in all.indexed) ...[if (i > 0) const SizedBox(width: Space.s8), _QuickCell(action: a)],
            ]),
          ),
        ),
      ),
    );
  }
}

/// Lets a child of the padded page list reach both screen edges.
class _Bleed extends StatelessWidget {
  const _Bleed({required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    return OverflowBox(maxWidth: w, minWidth: w, fit: OverflowBoxFit.deferToChild, child: child);
  }
}

/// One shortcut: the icon in its tone's circle (`action.*`), the label on up to two lines, a count badge for
/// what waits behind it, and for attendance the done / still-to-do mark with its words.
class _QuickCell extends ConsumerWidget {
  const _QuickCell({required this.action});
  final QuickActionDef action;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final f = ref.watch(fmtProvider);
    final tone = context.actionColors.of(action.tone);
    final label = action.label(l);
    final count = action.badge?.call(ref) ?? 0;
    final state = action.state?.call(ref, l);
    final mark = state == null ? null : (state.done ? context.semanticColors.success : context.semanticColors.warning);
    void open() => context.push(action.route);
    return Semantics(
      button: true,
      label: [count > 0 ? l.quickBadgeA11y(label, f.num(count)) : label, if (state != null) state.label].join(', '),
      excludeSemantics: true,
      onTap: open,
      child: Material(
        color: cs.surface,
        shape: RoundedRectangleBorder(borderRadius: Radii.brLg, side: BorderSide(color: cs.outlineVariant)),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          key: ValueKey('quick-${action.id}'),
          onTap: open,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: Sizes.minTarget + Space.s8, minWidth: 96, maxWidth: 168),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(Space.s12, Space.s12, Space.s16, Space.s12),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                Badge(
                  isLabelVisible: count > 0,
                  label: Text(f.num(count)),
                  child: Stack(clipBehavior: Clip.none, children: [
                    Icon(action.icon, size: 24, color: tone.fg),
                    if (state != null && mark != null)
                      PositionedDirectional(
                        top: -Space.s4,
                        end: -Space.s12,
                        child: Container(
                          width: 16,
                          height: 16,
                          decoration: BoxDecoration(color: mark.bg, shape: BoxShape.circle, border: Border.all(color: mark.fg)),
                          child: Icon(state.done ? AloIcons.check_rounded : AloIcons.priority_high_rounded, size: 10, color: mark.fg),
                        ),
                      ),
                  ]),
                ),
                const SizedBox(height: Space.s8),
                Text(label, style: t.labelMedium!.copyWith(color: cs.onSurface), maxLines: 2, overflow: TextOverflow.ellipsis),
                if (state != null && mark != null) Text(state.label, style: t.labelSmall!.copyWith(color: mark.fg, fontWeight: FontWeight.w700), maxLines: 2, overflow: TextOverflow.ellipsis),
              ]),
            ),
          ),
        ),
      ),
    );
  }
}

/// The summary card (the Home's "hero"). Owner request 2026-11-23: compact by default (amount, target and its
/// bar); a tap opens the visit target, cash / mobile / visits and the cash meter. The "Details ▾" pill says it can
/// be opened. 2026-11-26: the three work counts (promised / due / overdue) sit under the bar as KPI tiles in their
/// status colours; a tap scrolls to that section.
class _ProgressCard extends ConsumerStatefulWidget {
  const _ProgressCard({required this.priorities, required this.onKpi, this.broken});
  final TodayPriorities? priorities;
  final ValueChanged<HomeFilter> onKpi;

  /// How many customers are in the broken list (FR-M-086); null when promises are off for this user.
  final int? broken;
  @override
  ConsumerState<_ProgressCard> createState() => _ProgressCardState();
}

class _ProgressCardState extends ConsumerState<_ProgressCard> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final f = ref.watch(fmtProvider);
    final access = ref.watch(accessProvider);
    final totals = ref.watch(todayTotalsProvider).value ?? const DayTotals();
    final split = ref.watch(todayVisitSplitProvider).value ?? (solo: 0, coWork: 0);
    final visits = split.solo + split.coWork;
    // My target for today (1.10.0, from the last pull; ignored once stale).
    final my = ref.watch(myTargetProvider);
    final mine = access.flag('module.targets') && my != null && my.businessDate == ref.watch(todayProvider) ? my : null;
    final target = mine?.amountPoisha ?? 0;
    final ratio = target <= 0 ? 0.0 : (totals.total / target).clamp(0.0, 1.0);
    final visitTarget = mine?.visits ?? 0.0;
    final credit = ref.watch(todayVisitCreditProvider);
    final visitRatio = visitTarget <= 0 ? 0.0 : (credit / visitTarget).clamp(0.0, 1.0);
    final offDay = mine != null && !mine.workingDay;
    final done = context.semanticColors.success.fg;
    final p = widget.priorities;
    final st = context.statusColors;

    final details = <Widget>[
      const SizedBox(height: Space.s16),
      Container(
        padding: const EdgeInsets.all(Space.s12),
        decoration: BoxDecoration(color: cs.surfaceContainerLow, borderRadius: Radii.brLg, border: Border.all(color: cs.outlineVariant)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          if (visitTarget > 0) ...[
            Row(children: [
              Icon(AloIcons.where_to_vote_outlined, size: 18, color: cs.onSurfaceVariant),
              const SizedBox(width: Space.s4),
              Expanded(child: Text(l.todayVisitTarget, style: t.bodyMedium!.copyWith(color: cs.onSurfaceVariant))),
              Text(
                l.todayVisitTargetOf(f.dec(credit), f.dec(visitTarget)),
                style: AppTheme.tabular(t.titleSmall!).copyWith(color: visitRatio >= 1 ? done : null),
              ),
            ]),
            const SizedBox(height: Space.s4),
            ClipRRect(
              borderRadius: const BorderRadius.all(Radius.circular(Radii.full)),
              child: LinearProgressIndicator(value: visitRatio, minHeight: 6, color: visitRatio >= 1 ? done : cs.primary),
            ),
            const SizedBox(height: Space.s16),
          ],
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Expanded(child: _Metric(icon: AloIcons.payments_outlined, label: l.cashTodayCash, value: f.money(totals.cash))),
            const SizedBox(width: Space.s8),
            Expanded(child: _Metric(icon: AloIcons.phone_android_rounded, label: l.cashTodayMobile, value: f.money(totals.mobile))),
            const SizedBox(width: Space.s8),
            Expanded(
              child: _Metric(
                icon: AloIcons.where_to_vote_outlined,
                label: l.todayVisits,
                value: f.num(visits),
                hint: split.coWork > 0 ? l.todayVisitsJoint(f.num(split.coWork)) : null,
              ),
            ),
          ]),
        ]),
      ),
    ];

    // The hero is not a card: the sunrise with the day's amount under its arc, the target on one line, and the
    // three work counts as figures on a ruled strip.
    return Column(
      key: const Key('today-progress-card'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(
          button: true,
          expanded: _open,
          label: l.todayCollectedDetails,
          child: InkWell(
            borderRadius: Radii.brXl,
            onTap: () => setState(() => _open = !_open),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: Space.s8),
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                SunriseDial(
                  ratio: target > 0 ? ratio : 0,
                  done: ratio >= 1,
                  height: 156,
                  child: Column(mainAxisSize: MainAxisSize.min, children: [
                    Text(l.todayCollected, style: t.labelLarge!.copyWith(color: cs.onSurfaceVariant), maxLines: 1, overflow: TextOverflow.ellipsis),
                    FittedBox(fit: BoxFit.scaleDown, child: MoneyText(totals.total, style: t.displayMedium)),
                  ]),
                ),
                const SizedBox(height: Space.s12),
                Wrap(alignment: WrapAlignment.center, spacing: Space.s8, runSpacing: Space.s4, crossAxisAlignment: WrapCrossAlignment.center, children: [
                  Text(
                    target > 0 ? l.todayOfTarget(f.money(target)) : (offDay ? l.todayOffDay : l.todayNoTarget),
                    style: t.bodyMedium!.copyWith(color: cs.onSurfaceVariant),
                  ),
                  if (target > 0 && ratio < 1) Text(l.homeTargetPct(f.num((ratio * 100).floor())), style: AppTheme.tabular(t.labelLarge!).copyWith(color: cs.onSurface)),
                  if (ratio >= 1)
                    _TargetMet(label: l.todayTargetMet)
                  else if (mine?.source == 'personal' && target > 0)
                    Text(l.todayTargetPersonal, style: t.labelMedium!.copyWith(color: cs.primary)),
                  ExpandHint(open: _open),
                ]),
                AnimatedSize(
                  duration: Motion.base,
                  curve: Motion.standard,
                  alignment: Alignment.topCenter,
                  child: _open ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: details) : const SizedBox(width: double.infinity),
                ),
              ]),
            ),
          ),
        ),
        if (p != null) ...[
          const SizedBox(height: Space.s8),
          Container(height: 1.5, color: cs.onSurface),
          IntrinsicHeight(
            child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Expanded(child: _Kpi(label: l.homeKpiPromised, count: p.promised.length, style: st.of(AppStatus.promised), onTap: () => widget.onKpi(HomeFilter.promised))),
              VerticalDivider(width: 1, color: cs.outlineVariant),
              Expanded(child: _Kpi(label: l.homeKpiDue, count: p.due.length, style: st.of(AppStatus.dueToday), onTap: () => widget.onKpi(HomeFilter.due))),
              VerticalDivider(width: 1, color: cs.outlineVariant),
              Expanded(child: _Kpi(label: l.homeKpiOverdue, count: p.overdue.length, style: st.of(AppStatus.overdue), onTap: () => widget.onKpi(HomeFilter.overdue))),
            ]),
          ),
          Container(height: 1, color: cs.outlineVariant),
          if (widget.broken != null) _BrokenKpi(count: widget.broken!, onTap: () => widget.onKpi(HomeFilter.brokenPromise)),
          if (widget.broken != null) Container(height: 1, color: cs.outlineVariant),
        ],
      ],
    );
  }
}

/// One work count in its status colour (a zero is shown quietly, in the neutral tone).
class _Kpi extends ConsumerWidget {
  const _Kpi({required this.label, required this.count, required this.style, required this.onTap});
  final String label;
  final int count;
  final StatusStyle style;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final l = AppLocalizations.of(context);
    final n = ref.watch(fmtProvider).num(count);
    final zero = count == 0;
    final fg = zero ? cs.onSurfaceVariant : style.fg;
    return Semantics(
      button: true,
      label: l.homeKpiLabel(label, n),
      excludeSemantics: true,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: count == 0 ? null : onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: Sizes.row2),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: Space.s8, vertical: Space.s12),
              child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(n, style: AppTheme.tabular(t.headlineSmall!).copyWith(color: fg), maxLines: 1),
                Text(label, style: t.labelMedium!.copyWith(color: zero ? fg : cs.onSurface), maxLines: 2, overflow: TextOverflow.ellipsis),
              ]),
            ),
          ),
        ),
      ),
    );
  }
}

/// The broken-promise count of the summary card (FR-M-086): one full-width line under the three work counts, red
/// while anyone is in the broken list, quiet at zero. A tap picks the Broken promise filter, like the counts above.
class _BrokenKpi extends ConsumerWidget {
  const _BrokenKpi({required this.count, required this.onTap});
  final int count;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final l = AppLocalizations.of(context);
    final n = ref.watch(fmtProvider).num(count);
    final zero = count == 0;
    final st = context.semanticColors.danger;
    final fg = zero ? cs.onSurfaceVariant : st.fg;
    return Semantics(
      button: true,
      label: l.homeKpiLabel(l.homeKpiBroken, n),
      excludeSemantics: true,
      child: Material(
        key: const Key('home-kpi-broken'),
        type: MaterialType.transparency,
        child: InkWell(
          onTap: zero ? null : onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: Sizes.minTarget),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: Space.s8, vertical: Space.s8),
              child: Row(children: [
                Icon(AloIcons.heart_broken_rounded, size: 20, color: fg),
                const SizedBox(width: Space.s8),
                Expanded(child: Text(l.homeKpiBroken, style: t.labelLarge!.copyWith(color: fg), maxLines: 2, overflow: TextOverflow.ellipsis)),
                const SizedBox(width: Space.s8),
                Text(n, style: AppTheme.tabular(t.titleMedium!).copyWith(color: fg, fontWeight: FontWeight.w700)),
                if (!zero) Icon(AloIcons.chevron_right_rounded, size: 20, color: fg),
              ]),
            ),
          ),
        ),
      ),
    );
  }
}

/// "Target met" pill (success tone).
class _TargetMet extends StatelessWidget {
  const _TargetMet({required this.label});
  final String label;
  @override
  Widget build(BuildContext context) {
    final st = context.semanticColors.success;
    return DecoratedBox(
      decoration: BoxDecoration(color: st.bg, borderRadius: Radii.brSm),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: Space.s8, vertical: Space.s2),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(AloIcons.emoji_events_rounded, size: 16, color: st.fg),
          const SizedBox(width: Space.s4),
          Flexible(child: Text(label, style: Theme.of(context).textTheme.labelMedium!.copyWith(color: st.fg), maxLines: 1, overflow: TextOverflow.ellipsis)),
        ]),
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({required this.icon, required this.label, required this.value, this.hint});
  final IconData icon;
  final String label;
  final String value;

  /// Small line under the value (e.g. "4 joint").
  final String? hint;
  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [
        Icon(icon, size: 16, color: cs.onSurfaceVariant),
        const SizedBox(width: Space.s4),
        Flexible(child: Text(label, style: t.bodySmall!.copyWith(color: cs.onSurfaceVariant), maxLines: 1, overflow: TextOverflow.ellipsis)),
      ]),
      const SizedBox(height: 2),
      Text(value, style: AppTheme.tabular(t.titleMedium!)),
      if (hint != null) Text(hint!, style: t.bodySmall!.copyWith(color: cs.primary), maxLines: 1, overflow: TextOverflow.ellipsis),
    ]);
  }
}

