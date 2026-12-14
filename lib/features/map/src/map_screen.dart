import 'package:ashar_alo/core/theme/alo_icons.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:go_router/go_router.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/feature/feature_manifest.dart';
import '../../../core/location/location_engine.dart';
import '../../../core/map/map_defaults.dart';
import '../../../core/permissions/permission_service.dart';
import '../../../core/providers.dart';
import '../../../core/settings/ui_prefs.dart';
import '../../../core/theme/status_colors.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/ui/chips.dart';
import '../../../core/ui/common.dart';
import '../../../core/ui/paper.dart';
import '../../../core/ui/status_badge.dart';
import '../../../l10n/app_localizations.dart';
import '../../customers/customers.dart';
import '../../../core/map/map_tiles.dart';
import 'offline_area_screen.dart' show offlineMapAllowedProvider;

/// Map of my customers, pins tinted by status (FR-M-006). Tiles need the
/// network; pins and the preview card work offline.
class CustomerMapScreen extends ConsumerStatefulWidget {
  const CustomerMapScreen({super.key});
  @override
  ConsumerState<CustomerMapScreen> createState() => _CustomerMapScreenState();
}

/// Filters offered on the map / list (multi-select; none = everyone).
const mapFilterOptions = [CustomerFilter.dueToday, CustomerFilter.overdue, CustomerFilter.promisedToday, CustomerFilter.tagged, CustomerFilter.badSuggested];

/// Selected map filters; a customer shows when it matches any of them.
final mapFiltersProvider = StateProvider<Set<CustomerFilter>>((ref) => const {});

/// Map or list view (FR-M-024, owner request 2026-11-16).
final mapListModeProvider = StateProvider<bool>((ref) => false);

/// Customers after the map filters. Works offline: everything is local.
List<Customer> applyMapFilters(List<Customer> all, Set<CustomerFilter> filters, String today) =>
    filters.isEmpty ? all : all.where((c) => filters.any((f) => matchesFilter(c, f, today: today))).toList();

/// Nearest first; customers without a pin go last, then by name.
List<Customer> byDistance(List<Customer> list) => [...list]..sort((a, b) {
    final da = a.distanceM, db = b.distanceM;
    if (da != null && db != null) return da.compareTo(db);
    if (da != null) return -1;
    if (db != null) return 1;
    if (a.hasPin != b.hasPin) return a.hasPin ? -1 : 1;
    return a.row.nameBn.compareTo(b.row.nameBn);
  });

class _CustomerMapScreenState extends ConsumerState<CustomerMapScreen> {
  final _map = MapController();
  String? _selected;

  /// A fresh GPS reading taken on this screen (owner 2026-12-03): the shared position is refreshed only every
  /// 15 minutes and starts from the phone's last known position, which can be far away; the my-location button
  /// and opening the map read the phone afresh, like the pin screen does.
  GeoFix? _fresh;
  bool _locating = false;
  bool _ready = false;
  bool _touched = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _locate());
  }

  Future<void> _locate({bool bringHere = false}) async {
    if (_locating) return;
    setState(() => _locating = true);
    final engine = ref.read(locationEngineProvider);
    final fix = await engine.currentFix();
    if (!mounted) return;
    setState(() {
      _fresh = fix ?? _fresh;
      _locating = false;
    });
    final here = _fresh;
    if (here != null && _ready && (bringHere || !_touched)) {
      _map.move(LatLng(here.lat, here.lng), bringHere ? (_map.camera.zoom < 16 ? 16 : _map.camera.zoom) : 15);
    } else if (fix == null && bringHere) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(engine.lastFailureReason == 'location_off' ? AppLocalizations.of(context).gpsStatusOff : AppLocalizations.of(context).mapListNoFix)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final cs = Theme.of(context).colorScheme;
    final today = ref.watch(todayProvider);
    final everyone = ref.watch(branchCustomersProvider).value ?? const <Customer>[];
    final filters = ref.watch(mapFiltersProvider);
    final listMode = ref.watch(mapListModeProvider);
    final all = applyMapFilters(everyone, filters, today);
    final pinned = all.where((c) => c.hasPin).toList();
    final unpinned = everyone.where((c) => !c.hasPin).toList();
    final access = ref.watch(accessProvider);
    final canPropose = access.can(Perm.customerLocationPropose);
    // The reading taken here wins: the shared one may be the phone's old last known position (owner 2026-12-03).
    final fix = _fresh ?? ref.watch(currentFixProvider).value;
    final tilesOn = ref.watch(mapTilesEnabledProvider);
    final selected = pinned.where((c) => c.id == _selected && !c.onlyReturned).firstOrNull;
    // Layers of other features (map places, FR-PLC-001), each behind its flag and permission.
    final layers = ref.watch(mapLayersProvider);
    final longPress = layers.where((x) => x.onLongPress != null).firstOrNull;

    // My position, else the middle of my pins, else the app's default (Galachipa, a wider view).
    var center = defaultMapCenter;
    var zoom = defaultMapZoom;
    if (fix != null) {
      center = LatLng(fix.lat, fix.lng);
      zoom = 14;
    } else if (pinned.isNotEmpty) {
      center = LatLng(pinned.map((c) => c.row.lat!).reduce((a, b) => a + b) / pinned.length, pinned.map((c) => c.row.lng!).reduce((a, b) => a + b) / pinned.length);
      zoom = 14;
    }

    // Draw the most urgent pins last so they sit on top.
    final order = {AppStatus.current: 0, AppStatus.paid: 0, AppStatus.dueToday: 2, AppStatus.overdue: 3, AppStatus.promised: 4, AppStatus.tagged: 1};
    final sorted = [...pinned]..sort((a, b) => (order[a.primaryStatus(today)] ?? 0).compareTo(order[b.primaryStatus(today)] ?? 0));

    final controls = _Controls(
      everyone: everyone,
      shown: listMode ? all.length : pinned.length,
      listMode: listMode,
      noPin: unpinned.isNotEmpty && canPropose && !listMode ? _NoPinChip(count: unpinned.length, onTap: () => _showUnpinned(context, unpinned)) : null,
    );

    final t = Theme.of(context).textTheme;
    // The dock floats over this page (the shell extends the body under it): what sits at the bottom clears it.
    final bottomRoom = MediaQuery.paddingOf(context).bottom + Space.s12;

    if (listMode) {
      final list = byDistance(all);
      return Scaffold(
        body: SafeArea(
          bottom: false,
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Padding(padding: const EdgeInsets.fromLTRB(Space.screen, Space.s8, Space.screen, Space.s12), child: controls),
            if (fix == null)
              Padding(
                padding: const EdgeInsets.fromLTRB(Space.screen, 0, Space.screen, Space.s8),
                child: Text(l.mapListNoFix, style: t.bodySmall!.copyWith(color: cs.onSurfaceVariant)),
              ),
            // The head of the ledger: an ink rule, then the members nearest first.
            Padding(padding: const EdgeInsets.symmetric(horizontal: Space.screen), child: Container(height: 1.5, color: cs.onSurface)),
            Expanded(
              child: list.isEmpty
                  ? SingleChildScrollView(child: EmptyState(icon: AloIcons.view_list_rounded, title: l.mapListEmpty, body: ''))
                  : ListView.separated(
                      padding: EdgeInsets.only(bottom: bottomRoom + Space.s24),
                      itemCount: list.length,
                      separatorBuilder: (_, _) => const Divider(height: 1, indent: Space.screen, endIndent: Space.screen),
                      itemBuilder: (_, i) => CustomerTile(customer: list[i], onTap: () => context.push('/customers/${list[i].id}')),
                    ),
            ),
          ]),
        ),
      );
    }

    return Scaffold(
      body: Stack(
        children: [
          FlutterMap(
            mapController: _map,
            options: MapOptions(initialCenter: center, initialZoom: zoom, onMapReady: () => _ready = true, onPositionChanged: (_, gesture) {
              if (gesture) _touched = true;
            }, maxZoom: ref.watch(mapProviderConfigProvider).maxZoom.toDouble(), backgroundColor: cs.surfaceContainer, onTap: (_, _) => setState(() => _selected = null), onLongPress: longPress == null ? null : (_, p) => longPress.onLongPress!(context, ref, p.latitude, p.longitude)),
            children: [
              if (tilesOn) AloTileLayer(config: ref.watch(mapProviderConfigProvider)),
              for (final x in layers) x.layer(context, ref, MapLayerMode.interactive),
              MarkerLayer(
                markers: [
                  for (final c in sorted)
                    Marker(
                      point: LatLng(c.row.lat!, c.row.lng!),
                      width: 48,
                      height: 48,
                      alignment: Alignment.topCenter,
                      // FR-M-085: a customer whose every invoice was returned has a pin in the returned colour that does
                      // not open; one with some returned invoices carries the returned mark on its pin.
                      child: _Pin(
                        status: c.onlyReturned ? AppStatus.returned : c.primaryStatus(today),
                        selected: c.id == _selected,
                        returned: c.hasReturned,
                        onTap: c.onlyReturned ? null : () => setState(() => _selected = c.id),
                      ),
                    ),
                  if (fix != null) Marker(point: LatLng(fix.lat, fix.lng), width: 28, height: 28, child: const _MeDot()),
                ],
              ),
              if (tilesOn)
                Align(
                  alignment: Alignment.bottomLeft,
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(Space.s4, Space.s4, Space.s4, MediaQuery.paddingOf(context).bottom + Space.s4),
                    child: Text(ref.watch(mapProviderConfigProvider).attributionLine, style: t.labelSmall!.copyWith(color: cs.onSurfaceVariant)),
                  ),
                ),
            ],
          ),
          // The controls are one band of paper that hangs from the top edge (under the shell's status row), with
          // the dock shadow falling on the map: no chip floats on the tiles by itself.
          Align(
            alignment: Alignment.topCenter,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: Theme.of(context).scaffoldBackgroundColor,
                borderRadius: const BorderRadius.vertical(bottom: Radius.circular(Radii.xl)),
                border: Border(bottom: BorderSide(color: cs.outlineVariant)),
                boxShadow: Shadows.of(Theme.of(context).brightness, Shadows.dock),
              ),
              child: SafeArea(
                bottom: false,
                child: Padding(padding: const EdgeInsets.fromLTRB(Space.screen, Space.s8, Space.screen, Space.s12), child: SizedBox(width: double.infinity, child: controls)),
              ),
            ),
          ),
          if (pinned.isEmpty)
            Center(
              child: Padding(
                padding: const EdgeInsets.all(Space.s32),
                child: PaperPlate(
                  borderRadius: Radii.brLg,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: Space.s16, vertical: Space.s12),
                    child: Row(mainAxisSize: MainAxisSize.min, children: [
                      Icon(AloIcons.location_off_rounded, size: 20, color: cs.onSurfaceVariant),
                      const SizedBox(width: Space.s8),
                      Flexible(child: Text(filters.isEmpty ? l.mapNoPins : l.mapListEmpty, style: t.bodyMedium)),
                    ]),
                  ),
                ),
              ),
            ),
          // The locate button rides on top of the picked member's sheet, both clear of the dock.
          Positioned(
            left: Space.s12,
            right: Space.s12,
            bottom: bottomRoom,
            child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.end, children: [
              // FR-MF-328: save the part in view for offline use, only when the office allows area downloads.
              if (ref.watch(offlineMapAllowedProvider)) ...[
                Padding(
                  padding: const EdgeInsets.only(right: Space.s8),
                  child: PaperRoundButton(
                    key: const Key('map-offline'),
                    icon: AloIcons.cloud_download_rounded,
                    tooltip: l.offlineMapTitle,
                    onPressed: () => context.push('/map/offline', extra: _ready ? _map.camera.visibleBounds : null),
                  ),
                ),
                const SizedBox(height: Space.s12),
              ],
              Padding(
                padding: const EdgeInsets.only(right: Space.s8),
                child: PaperRoundButton(icon: AloIcons.my_location_rounded, tooltip: l.mapMyLocation, busy: _locating, onPressed: _locating ? null : () => _locate(bringHere: true)),
              ),
              if (selected != null) ...[const SizedBox(height: Space.s12), _Preview(customer: selected)],
            ]),
          ),
        ],
      ),
    );
  }
}

/// Top controls shared by map and list: view toggle, count, sync chip,
/// multi-select filters (with counts), and the "without location" chip.
class _Controls extends ConsumerWidget {
  const _Controls({required this.everyone, required this.shown, required this.listMode, this.noPin});
  final List<Customer> everyone;
  final int shown;
  final bool listMode;
  final Widget? noPin;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final f = ref.watch(fmtProvider);
    final cs = Theme.of(context).colorScheme;
    final today = ref.watch(todayProvider);
    final filters = ref.watch(mapFiltersProvider);
    final t = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // A Wrap, not a Row: on a 412 dp phone the two did not fit side by side (88 px overflow); the sync
        // chip now drops to its own line instead of being cut off.
        Wrap(alignment: WrapAlignment.spaceBetween, crossAxisAlignment: WrapCrossAlignment.center, spacing: Space.s8, runSpacing: Space.s8, children: [
          SegmentedButton<bool>(
            showSelectedIcon: false,
            style: SegmentedButton.styleFrom(minimumSize: const Size(48, 48), side: BorderSide.none),
            segments: [
              ButtonSegment(value: false, icon: const Icon(AloIcons.map_rounded), label: Text(l.mapViewMap)),
              ButtonSegment(value: true, icon: const Icon(AloIcons.view_list_rounded), label: Text(l.mapViewList)),
            ],
            selected: {listMode},
            onSelectionChanged: (s) => ref.read(mapListModeProvider.notifier).state = s.first,
          ),
          SyncChip(onTap: () => context.push('/sync')),
        ]),
        const SizedBox(height: Space.s8),
        SizedBox(
          height: 48,
          child: ListView(
            scrollDirection: Axis.horizontal,
            clipBehavior: Clip.none,
            children: [
              for (final x in mapFilterOptions)
                Padding(
                  padding: const EdgeInsets.only(right: Space.s8),
                  child: FilterChip(
                    selected: filters.contains(x),
                    label: Text('${filterLabel(l, x)} ${f.num(everyone.where((c) => matchesFilter(c, x, today: today)).length)}'),
                    onSelected: (on) {
                      final next = {...filters};
                      on ? next.add(x) : next.remove(x);
                      ref.read(mapFiltersProvider.notifier).state = next;
                    },
                  ),
                ),
              if (filters.isNotEmpty)
                ActionChip(
                  avatar: Icon(AloIcons.close_rounded, size: 18, color: cs.onSurfaceVariant),
                  label: Text(l.mapFilterClear),
                  onPressed: () => ref.read(mapFiltersProvider.notifier).state = const {},
                ),
            ],
          ),
        ),
        // Owner 2026-12-02: the counts sit tight under the chips, and "no location" is a compact chip beside the pin
        // count instead of a full-width banner below it. A Wrap: at 320 dp / 130 % text the chip drops to the next line.
        // The count reads as the page's kicker line: plain words on the paper, no pill around it.
        Wrap(spacing: Space.s12, runSpacing: Space.s4, crossAxisAlignment: WrapCrossAlignment.center, children: [
          ConstrainedBox(
            constraints: const BoxConstraints(minHeight: Sizes.minTarget),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              Flexible(
                child: Text(
                  listMode ? l.customersCount(f.num(shown)) : l.mapPinsCount(f.num(shown)),
                  key: const Key('map-count'),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: t.labelLarge!.copyWith(color: cs.onSurfaceVariant),
                ),
              ),
            ]),
          ),
          ?noPin,
        ]),
      ],
    );
  }
}

extension on _CustomerMapScreenState {
  void _showUnpinned(BuildContext context, List<Customer> unpinned) {
    final l = AppLocalizations.of(context);
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (sheet) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.6,
        maxChildSize: 0.9,
        builder: (_, scroll) => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(Space.screen, 0, Space.screen, Space.s12),
              child: Semantics(header: true, child: Text(l.mapNoPinTitle, style: Theme.of(context).textTheme.titleLarge)),
            ),
            const Divider(height: 1),
            Expanded(
              child: ListView.separated(
                controller: scroll,
                itemCount: unpinned.length,
                separatorBuilder: (_, _) => const Divider(height: 1, indent: Space.screen, endIndent: Space.screen),
                itemBuilder: (_, i) => CustomerTile(
                  customer: unpinned[i],
                  onTap: () {
                    Navigator.of(sheet).pop();
                    openPinCorrection(context, unpinned[i].id);
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// "N without location" — opens the list to set their pins (FR-CUS-008).
class _NoPinChip extends ConsumerWidget {
  const _NoPinChip({required this.count, required this.onTap});
  final int count;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final st = context.semanticColors.warning;
    final n = ref.watch(fmtProvider).num(count);
    // Compact: "লোকেশন নেই 1184 >" beside the pin count; TalkBack still reads the whole sentence.
    return Semantics(
      button: true,
      label: l.mapNoPinCount(n),
      excludeSemantics: true,
      child: Material(
        key: const Key('map-no-pin'),
        color: st.bg,
        borderRadius: const BorderRadius.all(Radius.circular(Radii.full)),
        child: InkWell(
          onTap: onTap,
          customBorder: const StadiumBorder(),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: Sizes.minTarget),
            child: Padding(
              padding: const EdgeInsets.only(left: Space.s12, right: Space.s8),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(AloIcons.add_location_alt_rounded, size: 18, color: st.fg),
                  const SizedBox(width: Space.s4),
                  Flexible(
                    child: Text(
                      l.mapNoPinShort(n),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.labelLarge!.copyWith(color: st.fg),
                    ),
                  ),
                  Icon(AloIcons.chevron_right_rounded, size: 18, color: st.fg),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Pin extends StatelessWidget {
  const _Pin({required this.status, required this.selected, required this.onTap, this.returned = false});
  final AppStatus status;
  final bool selected;

  /// Null: the pin does not open (FR-M-085, every invoice returned).
  final VoidCallback? onTap;

  /// The customer has an invoice returned in the ERP: the pin carries the returned mark (FR-M-085).
  final bool returned;
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final st = context.statusColors.of(status);
    final rt = context.statusColors.of(AppStatus.returned);
    final paper = Theme.of(context).colorScheme.surface;
    final size = selected ? 44.0 : 34.0;
    return Semantics(
      button: onTap != null,
      label: [
        if (status != AppStatus.returned) statusLabel(l, status),
        if (onTap == null) l.returnedCustomerOnlyA11y else if (returned) l.returnedCustomerMark,
      ].join(', '),
      child: GestureDetector(
        onTap: onTap,
        child: Stack(alignment: Alignment.center, children: [
          AnimatedContainer(
            duration: Motion.fast,
            width: size,
            height: size,
            decoration: BoxDecoration(
              color: st.fg,
              shape: BoxShape.circle,
              // A paper ring and the warm contact shadow of the token set (the near layer of `Shadows.dock`).
              border: Border.all(color: paper, width: selected ? 4 : 3),
              boxShadow: Shadows.of(Theme.of(context).brightness, [Shadows.dock.last]),
            ),
            child: Icon(statusIcon(status), size: size * 0.5, color: paper),
          ),
          if (returned && status != AppStatus.returned)
            PositionedDirectional(
              top: 0,
              end: 0,
              child: Container(
                key: const Key('pin-returned-mark'),
                width: 20,
                height: 20,
                decoration: BoxDecoration(color: rt.bg, shape: BoxShape.circle, border: Border.all(color: rt.fg, width: 1.5)),
                child: Icon(statusIcon(AppStatus.returned), size: 12, color: rt.fg),
              ),
            ),
        ]),
      ),
    );
  }
}

class _MeDot extends StatelessWidget {
  const _MeDot();
  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      decoration: BoxDecoration(color: cs.primary.withValues(alpha: 0.2), shape: BoxShape.circle),
      alignment: Alignment.center,
      child: Container(
        width: 14,
        height: 14,
        decoration: BoxDecoration(
          color: cs.primary,
          shape: BoxShape.circle,
          border: Border.all(color: cs.surface, width: 2),
        ),
      ),
    );
  }
}

/// The picked member, as a sheet over the map: their ledger row (a tap opens them), a rule, then the two things to
/// do from here: go there, and collect (the one marigold action).
class _Preview extends ConsumerWidget {
  const _Preview({required this.customer});
  final Customer customer;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final cs = Theme.of(context).colorScheme;
    return PaperPlate(
      borderRadius: Radii.brXxl,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomerTile(customer: customer, onTap: () => context.push('/customers/${customer.id}')),
          const Divider(height: 1, indent: Space.screen, endIndent: Space.screen),
          Padding(
            padding: const EdgeInsets.fromLTRB(Space.s16, Space.s12, Space.s16, Space.s16),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(minimumSize: const Size(0, Sizes.minTarget), padding: const EdgeInsets.symmetric(horizontal: Space.s12)),
                    onPressed: () => launchNavigate(customer.row.lat!, customer.row.lng!, customer.nameOf(Localizations.localeOf(context).languageCode)),
                    icon: const Icon(AloIcons.directions_rounded),
                    label: Text(l.actionNavigate, maxLines: 1, overflow: TextOverflow.ellipsis),
                  ),
                ),
                if (!customer.onlyReturned) const SizedBox(width: Space.s12),
                // FR-M-085: nothing to collect from a customer whose every invoice was returned.
                if (!customer.onlyReturned)
                  Expanded(
                    child: FilledButton.icon(
                      style: FilledButton.styleFrom(
                        minimumSize: const Size(0, Sizes.minTarget),
                        padding: const EdgeInsets.symmetric(horizontal: Space.s12),
                        backgroundColor: cs.tertiary,
                        foregroundColor: cs.onTertiary,
                      ),
                      onPressed: () => context.push('/collect/${customer.id}'),
                      icon: const Icon(AloIcons.payments_rounded),
                      label: Text(l.actionCollect, maxLines: 1, overflow: TextOverflow.ellipsis),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
