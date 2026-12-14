import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/db/app_database.dart' show CollectionRow;
import '../../../core/location/fix_grade.dart';
import '../../../core/location/location_engine.dart';
import '../../../core/location/tracking/break_policy.dart';
import '../../../core/permissions/permission_service.dart';
import '../../../core/providers.dart';
import '../../../core/settings/ui_prefs.dart';
import '../../../core/theme/alo_icons.dart';
import '../../../core/theme/status_colors.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/ui/common.dart';
import '../../../core/ui/paper.dart';
import '../../../core/ui/status_badge.dart';
import '../../../l10n/app_localizations.dart';
import '../../attendance/attendance.dart';
import '../../collections/collections.dart';
import '../../customers/customers.dart';
import 'domain/route_order.dart';

/// The members due today (FR-MF-327): the same members the collection sheet counts as "due today" (FR-MF-322) —
/// the branch in view, not colleagues' members, not those whose every loan was returned — in the sheet's usual
/// order (samity, then name; no samity last).
final routeDueMembersProvider = Provider.family<AsyncValue<List<Customer>>, String>((ref, lang) {
  final scope = ref.watch(homeScopeUserIdProvider);
  return ref.watch(branchCustomersProvider).whenData((all) {
    final due = [for (final c in all) if (c.row.dueToday && !c.isOthers(scope) && !c.onlyReturned) c];
    due.sort((a, b) {
      final sa = a.samityLabel(lang), sb = b.samityLabel(lang);
      if (sa != sb) {
        if (sa == null) return 1;
        if (sb == null) return -1;
        return sa.compareTo(sb);
      }
      return a.nameOf(lang).compareTo(b.nameOf(lang));
    });
    return due;
  });
});

/// Whether the route may read the phone's position now: on duty, or on a break that keeps tracking (FR-MF-170).
final routeMayLocateProvider = Provider<bool>((ref) {
  final s = ref.watch(todayAttendanceProvider.select((a) => a.value?.status));
  return routeMayLocate(
    onDuty: s == DayStatus.onDuty,
    onBreak: s == DayStatus.onBreak,
    breakPausesLocation: breakPausesTracking(onBreak: true, settings: ref.watch(serverSettingsProvider)),
  );
});

/// FR-MF-327 — আজকের রুট: today's due members, nearest first from where the officer stands (on duty only), the
/// members without a pin apart at the end. A poor GPS fix is marked, never a block; off duty nothing reads the GPS.
class RouteSheetScreen extends ConsumerStatefulWidget {
  const RouteSheetScreen({super.key});

  @override
  ConsumerState<RouteSheetScreen> createState() => _RouteSheetScreenState();
}

class _RouteSheetScreenState extends ConsumerState<RouteSheetScreen> {
  /// The position read on this page (never stored or sent; dropped when duty ends).
  GeoFix? _fix;
  bool _locating = false;
  bool _tried = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _locate());
  }

  /// One fresh fix, and only while duty allows it (CLAUDE.md §2.7): off duty this returns before any GPS call.
  Future<void> _locate() async {
    if (!mounted || _locating || !ref.read(routeMayLocateProvider)) return;
    setState(() => _locating = true);
    final fix = await ref.read(locationEngineProvider).currentFix(timeout: const Duration(seconds: 15));
    if (!mounted) return;
    setState(() {
      _locating = false;
      _tried = true;
      // Duty may have ended while the GPS answered: then the reading is not used.
      _fix = ref.read(routeMayLocateProvider) ? (fix ?? _fix) : null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final f = ref.watch(fmtProvider);
    final lang = Localizations.localeOf(context).languageCode;
    final may = ref.watch(routeMayLocateProvider);
    // Work-in (or the end of a paused break) while the page is open: read the position then.
    ref.listen<bool>(routeMayLocateProvider, (was, now) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        if (now && was != true) {
          _locate();
        } else if (!now) {
          setState(() {
            _fix = null;
            _tried = false;
          });
        }
      });
    });
    final onBreak = ref.watch(todayAttendanceProvider.select((a) => a.value?.status == DayStatus.onBreak));
    final fix = may ? _fix : null;
    final due = ref.watch(routeDueMembersProvider(lang));
    final collected = <String, int>{};
    for (final r in ref.watch(todayCollectionsProvider).value ?? const <CollectionRow>[]) {
      collected[r.customerId] = (collected[r.customerId] ?? 0) + r.amountPoisha;
    }
    final access = ref.watch(accessProvider);
    final canCollect = access.flag('module.collections') && access.can(Perm.collectionRecord);

    return Scaffold(
      appBar: paperAppBar(
        context,
        actions: [
          if (may)
            IconButton(
              key: const Key('route-relocate'),
              tooltip: l.routeRelocate,
              onPressed: _locating ? null : _locate,
              icon: const Icon(AloIcons.my_location_rounded),
            ),
          const SizedBox(width: Space.s8),
        ],
      ),
      body: due.when(
        loading: () => const LedgerSkeleton(),
        error: (_, _) => EmptyState(icon: AloIcons.error_outline_rounded, title: l.errorGeneric, body: ''),
        data: (list) {
          final byId = {for (final c in list) c.id: c};
          final plan = planRoute(
            [for (final c in list) RouteMember(id: c.id, lat: c.hasPin ? c.row.lat : null, lng: c.hasPin ? c.row.lng : null)],
            startLat: fix?.lat,
            startLng: fix?.lng,
          );
          final total = plan.totalM;
          return ListView(
            key: const Key('route-list'),
            padding: const EdgeInsets.only(bottom: Space.s48),
            children: [
              PageHead(
                kicker: f.date(ref.watch(todayProvider), withYear: true),
                title: l.routeTitle,
                below: fix == null
                    ? null
                    : Wrap(
                        spacing: Space.s8,
                        runSpacing: Space.s4,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          FixGradeBadge(accuracyM: fix.accuracyM),
                          Text(l.routeSortedNearest, style: Theme.of(context).textTheme.bodySmall!.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant)),
                        ],
                      ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: Space.screen),
                child: FigureStrip(
                  closed: true,
                  figures: [
                    Figure.text(key: const Key('route-fig-due'), label: l.routeFigDue, value: f.num(list.length)),
                    Figure.text(label: l.routeFigPinned, value: f.num(plan.stops.length)),
                    Figure.text(key: const Key('route-fig-total'), label: l.routeFigTotal, value: total == null ? '—' : f.distance(total)),
                  ],
                ),
              ),
              const SizedBox(height: Space.s16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: Space.screen),
                child: _LocationNote(may: may, onBreak: onBreak, locating: _locating, noFix: may && _tried && !_locating && fix == null, onRetry: _locate),
              ),
              const SizedBox(height: Space.s8),
              if (list.isEmpty)
                EmptyState(icon: AloIcons.signpost_rounded, title: l.routeEmpty, body: l.routeEmptyBody)
              else ...[
                LedgerRows(
                  indent: Space.screen,
                  endIndent: Space.screen,
                  children: [
                    for (final s in plan.stops)
                      _StopRow(
                        key: ValueKey('route-stop-${s.member.id}'),
                        customer: byId[s.member.id]!,
                        line: [
                          l.routeStopNo(f.num(s.no)),
                          if (s.legM != null) s.no == 1 ? l.routeFromYou(f.distance(s.legM!)) : l.routeFromPrevious(f.distance(s.legM!)),
                        ].join(' · '),
                        collectedPoisha: collected[s.member.id] ?? 0,
                        canCollect: canCollect,
                      ),
                  ],
                ),
                if (plan.unpinned.isNotEmpty) ...[
                  SectionHeader(l.routeNoPin(f.num(plan.unpinned.length)), key: const Key('route-no-pin')),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(Space.screen, 0, Space.screen, Space.s8),
                    child: Text(l.routeNoPinHint, style: Theme.of(context).textTheme.bodySmall!.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant)),
                  ),
                  LedgerRows(
                    indent: Space.screen,
                    endIndent: Space.screen,
                    children: [
                      for (final m in plan.unpinned)
                        _StopRow(
                          key: ValueKey('route-nopin-${m.id}'),
                          customer: byId[m.id]!,
                          line: null,
                          collectedPoisha: collected[m.id] ?? 0,
                          canCollect: canCollect,
                        ),
                    ],
                  ),
                ],
              ],
            ],
          );
        },
      ),
    );
  }
}

/// Why the list is (or is not) by distance: off duty, a break without location, looking, or no fix.
class _LocationNote extends StatelessWidget {
  const _LocationNote({required this.may, required this.onBreak, required this.locating, required this.noFix, required this.onRetry});
  final bool may;
  final bool onBreak;
  final bool locating;
  final bool noFix;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final sem = context.semanticColors;
    Widget note(Key key, StatusStyle tone, IconData icon, String title, String? body, {Widget? action}) => MarginNote(
      key: key,
      tone: tone,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, size: 20, color: tone.fg),
              const SizedBox(width: Space.s8),
              Expanded(child: Text(title, style: t.bodyLarge!.copyWith(fontWeight: FontWeight.w600, color: tone.fg))),
            ],
          ),
          if (body != null) ...[const SizedBox(height: Space.s4), Text(body, style: t.bodyMedium)],
          if (action != null) ...[const SizedBox(height: Space.s8), action],
        ],
      ),
    );
    if (!may && onBreak) return note(const Key('route-note-break'), sem.warning, AloIcons.coffee_rounded, l.routeOnBreak, l.routeOffDutyBody);
    if (!may) return note(const Key('route-note-off-duty'), sem.info, AloIcons.work_off_rounded, l.routeOffDuty, l.routeOffDutyBody);
    if (locating) return note(const Key('route-note-locating'), sem.info, AloIcons.my_location_rounded, l.routeLocating, null);
    if (noFix) {
      return note(
        const Key('route-note-no-fix'),
        sem.warning,
        AloIcons.location_disabled_rounded,
        l.routeNoFix,
        l.routeNoFixBody,
        action: OutlinedButton.icon(
          style: OutlinedButton.styleFrom(minimumSize: const Size(0, Sizes.minTarget)),
          onPressed: onRetry,
          icon: const Icon(AloIcons.refresh_rounded),
          label: Text(l.routeRelocate),
        ),
      );
    }
    return const SizedBox.shrink();
  }
}

/// One member of the route: the member's ledger row (a tap opens the member), then the stop line with the way there
/// and the collect action (FR-MF-327).
class _StopRow extends ConsumerWidget {
  const _StopRow({super.key, required this.customer, required this.line, required this.collectedPoisha, required this.canCollect});
  final Customer customer;

  /// "১ নং · আপনার থেকে ৩০০ মি"; null for a member without a pin.
  final String? line;
  final int collectedPoisha;
  final bool canCollect;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final f = ref.watch(fmtProvider);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final name = customer.nameOf(Localizations.localeOf(context).languageCode);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        // The distance the customer list would show comes from the shared position, which may be read off duty:
        // the route shows only its own legs.
        CustomerTile(
          customer: customer.withDistance(null),
          amountOverride: customer.installment,
          amountCaption: customer.installment == null ? null : l.routeInstalment,
          onTap: () => context.push('/customers/${customer.id}'),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(Space.screen, 0, Space.screen, Space.s12),
          child: Wrap(
            spacing: Space.s8,
            runSpacing: Space.s8,
            crossAxisAlignment: WrapCrossAlignment.center,
            alignment: WrapAlignment.spaceBetween,
            children: [
              if (line != null || collectedPoisha > 0)
                Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (line != null) Text(line!, style: t.labelLarge!.copyWith(color: cs.onSurfaceVariant)),
                    if (collectedPoisha > 0) ...[
                      const SizedBox(height: Space.s4),
                      StatusBadge(AppStatus.paid, dense: true, label: l.routePaidToday(f.money(collectedPoisha))),
                    ],
                  ],
                ),
              // A Wrap, not a Row: at font scale 1.3 on a 360 dp phone both buttons do not fit on one line.
              Wrap(
                spacing: Space.s8,
                runSpacing: Space.s8,
                children: [
                  if (customer.hasPin)
                    Semantics(
                      label: l.routeNavigateA11y(name),
                      button: true,
                      excludeSemantics: true,
                      child: OutlinedButton.icon(
                        key: ValueKey('route-nav-${customer.id}'),
                        style: OutlinedButton.styleFrom(minimumSize: const Size(0, Sizes.minTarget), padding: const EdgeInsets.symmetric(horizontal: Space.s12)),
                        onPressed: () => launchNavigate(customer.row.lat!, customer.row.lng!, name),
                        icon: const Icon(AloIcons.directions_rounded, size: 20),
                        label: Text(l.actionNavigate, maxLines: 1),
                      ),
                    ),
                  if (canCollect)
                    Semantics(
                      label: l.routeCollectA11y(name),
                      button: true,
                      excludeSemantics: true,
                      child: FilledButton.icon(
                        key: ValueKey('route-collect-${customer.id}'),
                        style: FilledButton.styleFrom(
                          minimumSize: const Size(0, Sizes.minTarget),
                          padding: const EdgeInsets.symmetric(horizontal: Space.s12),
                          backgroundColor: cs.tertiary,
                          foregroundColor: cs.onTertiary,
                        ),
                        onPressed: () => context.push('/collect/${customer.id}'),
                        icon: const Icon(AloIcons.payments_rounded, size: 20),
                        label: Text(l.actionCollect, maxLines: 1),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
