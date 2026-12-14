import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/map/map_tiles.dart' show tileFreshAge;
import '../../../core/map/offline_area.dart';
import '../../../core/map/tile_warmer.dart';
import '../../../core/providers.dart';
import '../../../core/settings/ui_prefs.dart';
import '../../../core/theme/alo_icons.dart';
import '../../../core/theme/status_colors.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/ui/paper.dart';
import '../../../l10n/app_localizations.dart';
import '../../customers/customers.dart';

/// Whether the office lets this phone download map areas (`MapConfig.offline.allowed`); every entry to the
/// download hides without it (FR-MF-328).
final offlineMapAllowedProvider = Provider<bool>((ref) => ref.watch(mapProviderConfigProvider).canSaveOffline);

/// FR-MF-328 — এলাকার ম্যাপ নামিয়ে রাখুন: saves the tiles of one area (the part of the map in view, or the branch's
/// member pins with some room) into the tile cache every map reads, within the office's offline policy. The
/// download runs while this page is open: leaving it stops the download (the tiles saved so far stay).
class OfflineAreaScreen extends ConsumerStatefulWidget {
  const OfflineAreaScreen({super.key, this.visible});

  /// The part of the map in view when opened from the map; null: around the branch's member pins.
  final LatLngBounds? visible;

  @override
  ConsumerState<OfflineAreaScreen> createState() => _OfflineAreaScreenState();
}

class _OfflineAreaScreenState extends ConsumerState<OfflineAreaScreen> {
  WarmProgress? _progress;
  WarmResult? _result;
  bool _running = false;
  bool _cancel = false;

  @override
  void dispose() {
    // Leaving the page stops the download between two tiles.
    _cancel = true;
    super.dispose();
  }

  Future<void> _start(OfflinePlan plan, LatLngBounds area) async {
    final config = ref.read(mapProviderConfigProvider);
    setState(() {
      _running = true;
      _cancel = false;
      _result = null;
      _progress = WarmProgress(total: plan.tileCount);
    });
    final result = await ref.read(tileWarmerProvider).warm(
      config: config,
      tiles: enumerateTiles(area, plan.minZoom, plan.maxZoom).toList(),
      cancelled: () => _cancel,
      onProgress: (p) {
        if (mounted) setState(() => _progress = p);
      },
    );
    if (!mounted) return;
    setState(() {
      _running = false;
      _result = result;
      _progress = result.progress;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final f = ref.watch(fmtProvider);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final sem = context.semanticColors;
    final config = ref.watch(mapProviderConfigProvider);
    final pins = [
      for (final c in ref.watch(branchCustomersProvider).value ?? const <Customer>[])
        if (c.hasPin) LatLng(c.row.lat!, c.row.lng!),
    ];
    final area = widget.visible ?? boundsAroundPins(pins);
    final plan = planOfflineArea(area: area, config: config);
    String km2(double v) => l.offlineKm2(f.num(v < 10 ? (v * 10).round() / 10 : v.round()));

    Widget note(Key key, StatusStyle tone, IconData icon, String text) => MarginNote(
      key: key,
      tone: tone,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: tone.fg),
          const SizedBox(width: Space.s8),
          Expanded(child: Text(text, style: t.bodyMedium)),
        ],
      ),
    );

    final refusal = switch (plan.refusal) {
      null => null,
      OfflineRefusal.notAllowed => l.offlineNotAllowed,
      OfflineRefusal.noArea => l.offlineNoArea,
      OfflineRefusal.tooLarge => l.offlineTooLarge(km2(plan.areaKm2), km2(plan.maxAreaKm2 ?? 0)),
      OfflineRefusal.tooManyTiles => l.offlineTooManyTiles(f.count(offlineCapFor(config.offline))),
    };
    final p = _progress;
    final r = _result;

    return Scaffold(
      appBar: paperAppBar(context),
      body: ListView(
        padding: const EdgeInsets.only(bottom: Space.s48),
        children: [
          PageHead(title: l.offlineMapTitle, kicker: widget.visible != null ? l.offlineAreaVisible : l.offlineAreaPins, body: l.offlineMapBody(f.num(tileFreshAge.inDays))),
          if (plan.refusal != OfflineRefusal.notAllowed && plan.refusal != OfflineRefusal.noArea)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: Space.screen),
              child: FigureStrip(
                closed: true,
                figures: [
                  Figure.text(key: const Key('offline-fig-area'), label: l.offlineFigArea, value: km2(plan.areaKm2)),
                  Figure.text(label: l.offlineFigZoom, value: '${f.num(plan.minZoom)}–${f.num(plan.maxZoom)}'),
                  Figure.text(key: const Key('offline-fig-tiles'), label: l.offlineFigTiles, value: plan.ok ? f.count(plan.tileCount) : '—'),
                ],
              ),
            ),
          const SizedBox(height: Space.s16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: Space.screen),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (refusal != null)
                  note(const Key('offline-refused'), sem.danger, AloIcons.block_rounded, refusal)
                else ...[
                  note(const Key('offline-wifi'), sem.info, AloIcons.wifi_rounded, l.offlineWifiHint(f.num((plan.approxBytes / 1000000).ceil()))),
                  const SizedBox(height: Space.s8),
                  // The server's rate (default 2 a second) sets how long it takes; say so before it starts.
                  note(
                    const Key('offline-time'),
                    sem.info,
                    AloIcons.schedule_rounded,
                    l.offlineTimeHint(f.num((plan.tileCount / config.offline.requestsPerSecond(offlineTilesPerSecond) / 60).ceil().clamp(1, 1 << 30))),
                  ),
                  if (config.offline.termsNote(Localizations.localeOf(context).languageCode) case final terms?) ...[
                    const SizedBox(height: Space.s8),
                    note(const Key('offline-terms'), sem.info, AloIcons.info_outline_rounded, terms),
                  ],
                  if (plan.zoomCut) ...[
                    const SizedBox(height: Space.s8),
                    note(const Key('offline-zoom-cut'), sem.warning, AloIcons.info_outline_rounded, l.offlineZoomCut(f.count(offlineCapFor(config.offline)), f.num(plan.maxZoom))),
                  ],
                  const SizedBox(height: Space.s20),
                  if (p != null && (_running || r != null)) ...[
                    Semantics(
                      liveRegion: true,
                      label: l.offlineProgress(f.count(p.done), f.count(p.total)),
                      child: ClipRRect(
                        borderRadius: Radii.brSm,
                        child: LinearProgressIndicator(key: const Key('offline-progress'), value: p.ratio, minHeight: 8, backgroundColor: cs.surfaceContainerHigh),
                      ),
                    ),
                    const SizedBox(height: Space.s8),
                    Text(l.offlineProgress(f.count(p.done), f.count(p.total)), style: t.labelLarge!.copyWith(color: cs.onSurfaceVariant)),
                    const SizedBox(height: Space.s16),
                  ],
                  if (r != null) ...[
                    note(
                      const Key('offline-result'),
                      r.cancelled ? sem.warning : (r.progress.failed > 0 ? sem.warning : sem.success),
                      r.cancelled ? AloIcons.stop_circle_rounded : AloIcons.check_circle_rounded,
                      [
                        r.cancelled ? l.offlineCancelled : l.offlineDone,
                        l.offlineResult(f.count(r.progress.fetched), f.count(r.progress.kept), f.count(r.progress.failed)),
                        if (r.progress.failed > 0) l.offlineFailedHint,
                      ].join('\n'),
                    ),
                    const SizedBox(height: Space.s16),
                  ],
                  if (_running) ...[
                    OutlinedButton.icon(
                      key: const Key('offline-cancel'),
                      style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(Sizes.primaryButton)),
                      onPressed: _cancel ? null : () => setState(() => _cancel = true),
                      icon: const Icon(AloIcons.stop_circle_rounded),
                      label: Text(l.offlineCancel),
                    ),
                    const SizedBox(height: Space.s8),
                    Text(l.offlineStayHint, style: t.bodySmall!.copyWith(color: cs.onSurfaceVariant)),
                  ] else
                    FilledButton.icon(
                      key: const Key('offline-start'),
                      style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(Sizes.primaryButton)),
                      onPressed: () => _start(plan, area!),
                      icon: const Icon(AloIcons.cloud_download_rounded),
                      label: Text(r == null ? l.offlineStart : l.offlineAgain),
                    ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
