import 'package:flutter_map/flutter_map.dart';
import 'package:material_ui/material_ui.dart';

import 'dart:convert';

import '../api/api_models.dart';

/// Which tile service draws the map (FR-MF-325): field-api's `MapConfig.provider` (contract 1.95.0).
enum MapProviderKind {
  osm,
  barikoi,
  google,
  maptiler,
  custom;

  static MapProviderKind parse(Object? v) => switch (v) {
    'barikoi' => barikoi,
    'google' => google,
    'maptiler' => maptiler,
    'custom' => custom,
    _ => osm,
  };
}

/// OpenStreetMap's standard tiles: the fallback for every provider and the default before the server answers.
const osmUrlTemplate = 'https://tile.openstreetmap.org/{z}/{x}/{y}.png';
const osmAttribution = '© OpenStreetMap contributors';

/// Whether the office lets phones download an area for offline use (`MapConfig.offline`). The app only caches tiles
/// it has drawn until this says `allowed`.
@immutable
class MapOfflinePolicy {
  const MapOfflinePolicy({this.allowed = false, this.maxAreaKm2, this.maxZoom});
  factory MapOfflinePolicy.fromJson(Object? j) => j is Map<String, dynamic>
      ? MapOfflinePolicy(allowed: j['allowed'] == true, maxAreaKm2: (j['maxAreaKm2'] as num?)?.toDouble(), maxZoom: (j['maxZoom'] as num?)?.toInt())
      : const MapOfflinePolicy();
  final bool allowed;
  final double? maxAreaKm2;
  final int? maxZoom;

  Json toJson() => {'allowed': allowed, 'maxAreaKm2': maxAreaKm2, 'maxZoom': maxZoom};

  @override
  bool operator ==(Object other) => other is MapOfflinePolicy && other.allowed == allowed && other.maxAreaKm2 == maxAreaKm2 && other.maxZoom == maxZoom;

  @override
  int get hashCode => Object.hash(allowed, maxAreaKm2, maxZoom);
}

/// The map provider the app draws with: the office's choice from field-api's `MapConfig`, with its OSM fallback.
@immutable
class MapProviderConfig {
  const MapProviderConfig({
    required this.kind,
    required this.urlTemplate,
    required this.attribution,
    this.subdomains = const [],
    this.minZoom = 0,
    this.maxZoom = 19,
    this.fallbackUrlTemplate,
    this.fallbackAttribution,
    this.problem,
    this.offline = const MapOfflinePolicy(),
  });

  /// From field-api's `MapConfig` (contract 1.95.0; the MF route `GET /mf/maps/config?client=app` answers the same
  /// shape): `provider`, `tileUrl` (raster `{z}/{x}/{y}`, key inside, may be null), `styleUrl`, `attribution`,
  /// `minZoom`, `maxZoom`, `problem`, `offline`, `fallback` {`tileUrl`, `attribution`, …}. The app draws raster tiles
  /// only: without a usable `tileUrl` (a style-only provider, or a `problem`) it draws the fallback.
  factory MapProviderConfig.fromMapConfig(Json j) {
    final fallback = j['fallback'] is Map<String, dynamic> ? j['fallback'] as Json : const <String, dynamic>{};
    // The server's fallback when it names a usable one; otherwise OSM is drawn without being stored as a choice.
    final named = fallback['tileUrl'] is String && _usable(fallback['tileUrl'] as String) ? fallback['tileUrl'] as String : null;
    final fbUrl = named ?? osmUrlTemplate;
    final fbAttribution = named == null ? osmAttribution : ((fallback['attribution'] as String?) ?? osmAttribution);
    final tile = j['tileUrl'];
    final offline = MapOfflinePolicy.fromJson(j['offline']);
    final problem = j['problem'] as String?;
    int zoom(Object? v, int d) => ((v as num?)?.toInt() ?? d).clamp(0, 22);
    if (tile is String && _usable(tile)) {
      return MapProviderConfig(
        kind: MapProviderKind.parse(j['provider']),
        urlTemplate: tile,
        attribution: (j['attribution'] as String?) ?? '',
        minZoom: zoom(j['minZoom'], 0),
        maxZoom: zoom(j['maxZoom'], 19),
        fallbackUrlTemplate: named,
        fallbackAttribution: named == null ? null : fbAttribution,
        problem: problem,
        offline: offline,
      );
    }
    return MapProviderConfig(
      kind: MapProviderKind.osm,
      urlTemplate: fbUrl,
      attribution: fbAttribution,
      minZoom: zoom(fallback['minZoom'], 0),
      maxZoom: zoom(fallback['maxZoom'], 19),
      problem: problem,
      offline: offline,
    );
  }

  /// From the older app-config `tileProvider` (until the MF map route exists), else OSM.
  factory MapProviderConfig.fromTileProvider(TileProviderConfig? tileProvider) {
    if (tileProvider != null && _usable(tileProvider.urlTemplate)) {
      return MapProviderConfig(
        kind: tileProvider.urlTemplate.contains('openstreetmap.org') ? MapProviderKind.osm : MapProviderKind.custom,
        urlTemplate: tileProvider.urlTemplate,
        attribution: tileProvider.attribution,
        subdomains: tileProvider.subdomains,
        maxZoom: tileProvider.maxZoom,
      );
    }
    return osm;
  }

  /// Stored on the phone (key [storeKey]) in the `MapConfig` shape, so an offline start draws with the last good one.
  Json toJson() => {
    'provider': kind.name,
    'tileUrl': urlTemplate,
    'attribution': attribution,
    'minZoom': minZoom,
    'maxZoom': maxZoom,
    'problem': problem,
    'offline': offline.toJson(),
    if (subdomains.isNotEmpty) 'subdomains': subdomains,
    if (fallbackUrlTemplate != null) 'fallback': {'provider': 'osm', 'tileUrl': fallbackUrlTemplate, 'attribution': fallbackAttribution ?? osmAttribution},
  };

  static const storeKey = 'map_provider';

  /// The stored provider, or null when nothing (or nothing usable) is stored.
  static MapProviderConfig? fromStored(String? raw) {
    if (raw == null) return null;
    try {
      final j = jsonDecode(raw);
      if (j is! Map<String, dynamic> || j['tileUrl'] is! String || !_usable(j['tileUrl'] as String)) return null;
      final c = MapProviderConfig.fromMapConfig(j);
      return c.copyWithSubdomains(((j['subdomains'] as List?) ?? const []).whereType<String>().toList());
    } on FormatException {
      return null;
    }
  }

  MapProviderConfig copyWithSubdomains(List<String> s) => MapProviderConfig(
    kind: kind,
    urlTemplate: urlTemplate,
    attribution: attribution,
    subdomains: s,
    minZoom: minZoom,
    maxZoom: maxZoom,
    fallbackUrlTemplate: fallbackUrlTemplate,
    fallbackAttribution: fallbackAttribution,
    problem: problem,
    offline: offline,
  );

  static const osm = MapProviderConfig(kind: MapProviderKind.osm, urlTemplate: osmUrlTemplate, attribution: osmAttribution);

  /// Only https templates with the three tile placeholders are drawn; anything else is treated as missing.
  static bool _usable(String url) => url.startsWith('https://') && url.contains('{z}') && url.contains('{x}') && url.contains('{y}');

  final MapProviderKind kind;
  final String urlTemplate;
  final String attribution;
  final List<String> subdomains;
  final int minZoom;
  final int maxZoom;

  /// The server's fallback (OSM); OSM when it gives none.
  final String? fallbackUrlTemplate;
  final String? fallbackAttribution;

  /// The server's reason the chosen provider is not drawn (`KEY_MISSING`, `PROVIDER_UNAVAILABLE`), or null.
  final String? problem;
  final MapOfflinePolicy offline;

  /// What a tile that fails on [urlTemplate] is fetched from: the server's fallback, or OSM — never the same URL.
  String? get effectiveFallback {
    final f = fallbackUrlTemplate ?? osmUrlTemplate;
    return f == urlTemplate ? null : f;
  }

  /// The attribution line under the map: the provider's, plus the fallback's when it may be drawn.
  String get attributionLine {
    final fb = effectiveFallback == null ? null : (fallbackAttribution ?? osmAttribution);
    final parts = [if (attribution.isNotEmpty) attribution, if (fb != null && fb != attribution) fb];
    return parts.join(' · ');
  }

  @override
  bool operator ==(Object other) =>
      other is MapProviderConfig &&
      other.kind == kind &&
      other.urlTemplate == urlTemplate &&
      other.attribution == attribution &&
      other.minZoom == minZoom &&
      other.maxZoom == maxZoom &&
      other.fallbackUrlTemplate == fallbackUrlTemplate &&
      other.fallbackAttribution == fallbackAttribution &&
      other.problem == problem &&
      other.offline == offline &&
      other.subdomains.join(',') == subdomains.join(',');

  @override
  int get hashCode =>
      Object.hash(kind, urlTemplate, attribution, minZoom, maxZoom, fallbackUrlTemplate, fallbackAttribution, problem, offline, subdomains.join(','));
}

/// How long a tile on the phone counts as fresh, whatever the tile server says: a field month, so a village visited
/// last week still shows its roads without network (FR-MF-325).
const tileFreshAge = Duration(days: 30);

/// The most tile data kept on the phone (oldest go first).
const tileCacheBytes = 300 * 1000 * 1000;

/// The one tile layer of the app: the configured provider, the fallback when a tile fails, and the on-phone cache.
class AloTileLayer extends StatelessWidget {
  const AloTileLayer({super.key, required this.config});
  final MapProviderConfig config;

  static NetworkTileProvider? _provider;

  /// One provider (and one cache) for every map of the app. The offline area download (FR-MF-328) fetches through
  /// it too, so what it saves is what the maps read.
  static NetworkTileProvider get provider => _provider ??= NetworkTileProvider(
    cachingProvider: BuiltInMapCachingProvider.getOrCreateInstance(maxCacheSize: tileCacheBytes, overrideFreshAge: tileFreshAge),
  );

  @override
  Widget build(BuildContext context) => aloTileOptions(config);
}

/// The app's tile layer for [config]: the one definition of tile URLs, fallback, zoom and User-Agent. The maps draw
/// it; the offline area download builds the same one (never mounted) to ask the provider for each tile, so a
/// downloaded tile has the very URL (the cache key) a map will look up.
TileLayer aloTileOptions(MapProviderConfig config, {Key? key}) => TileLayer(
  key: key,
  urlTemplate: config.urlTemplate,
  fallbackUrl: config.effectiveFallback,
  subdomains: config.subdomains,
  maxNativeZoom: config.maxZoom,
  userAgentPackageName: 'bd.asharalo.field',
  tileProvider: AloTileLayer.provider,
);

/// The provider's attribution in a corner of a map (OSM's licence asks for it on every map that draws its tiles).
class AloAttribution extends StatelessWidget {
  const AloAttribution({super.key, required this.config});
  final MapProviderConfig config;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return SimpleAttributionWidget(
      source: Text(config.attributionLine, style: Theme.of(context).textTheme.labelSmall!.copyWith(color: cs.onSurfaceVariant)),
      backgroundColor: cs.surface.withValues(alpha: 0.85),
    );
  }
}
