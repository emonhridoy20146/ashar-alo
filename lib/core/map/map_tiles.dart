import 'package:flutter_map/flutter_map.dart';
import 'package:material_ui/material_ui.dart';

import 'dart:convert';

import '../api/api_models.dart';

/// Which tile service draws the map (FR-MF-325). The office picks it in field-api; the app reads it from
/// `GET /mf/meta/app-config`. Every map of the app draws its tiles through [AloTileLayer], so a change of
/// provider reaches all of them at once.
enum MapProviderKind {
  osm,
  barikoi,
  google,
  custom;

  static MapProviderKind parse(Object? v) => switch (v) {
    'barikoi' => barikoi,
    'google' => google,
    'custom' => custom,
    _ => osm,
  };
}

/// OpenStreetMap's standard tiles: the fallback for every provider and the default before the server answers.
const osmUrlTemplate = 'https://tile.openstreetmap.org/{z}/{x}/{y}.png';
const osmAttribution = '© OpenStreetMap contributors';

/// The map provider the app uses: the server's choice, with OSM as the fallback when it fails.
@immutable
class MapProviderConfig {
  const MapProviderConfig({
    required this.kind,
    required this.urlTemplate,
    required this.attribution,
    this.subdomains = const [],
    this.maxZoom = 19,
    this.fallbackUrlTemplate,
  });

  /// From app-config: the new `mapProvider` object when the server sends one (`kind`, `urlTemplate`, `subdomains`,
  /// `attribution`, `maxZoom`, `fallbackUrlTemplate`), else the older `tileProvider`, else OSM. A `mapProvider` without
  /// a usable URL (e.g. a provider the app cannot draw) falls back to the older field, then OSM.
  factory MapProviderConfig.fromAppConfig(Json? mapProvider, TileProviderConfig? tileProvider) {
    final url = mapProvider?['urlTemplate'];
    if (mapProvider != null && url is String && _usable(url)) {
      final kind = MapProviderKind.parse(mapProvider['kind']);
      final fallback = mapProvider['fallbackUrlTemplate'];
      return MapProviderConfig(
        kind: kind,
        urlTemplate: url,
        attribution: (mapProvider['attribution'] as String?) ?? (kind == MapProviderKind.osm ? osmAttribution : ''),
        subdomains: ((mapProvider['subdomains'] as List?) ?? const []).whereType<String>().toList(),
        maxZoom: ((mapProvider['maxZoom'] as num?)?.toInt() ?? 19).clamp(1, 22),
        fallbackUrlTemplate: fallback is String && _usable(fallback) ? fallback : null,
      );
    }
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

  /// Stored on the phone (key [storeKey]) so a start without network still draws with the office's provider.
  Json toJson() => {
    'kind': kind.name,
    'urlTemplate': urlTemplate,
    'attribution': attribution,
    'subdomains': subdomains,
    'maxZoom': maxZoom,
    'fallbackUrlTemplate': ?fallbackUrlTemplate,
  };

  static const storeKey = 'map_provider';

  /// The stored provider, or null when nothing (or nothing usable) is stored.
  static MapProviderConfig? fromStored(String? raw) {
    if (raw == null) return null;
    try {
      final j = jsonDecode(raw);
      if (j is! Map<String, dynamic>) return null;
      final c = MapProviderConfig.fromAppConfig(j, null);
      return c == osm && j['urlTemplate'] != osmUrlTemplate ? null : c;
    } on FormatException {
      return null;
    }
  }

  static const osm = MapProviderConfig(kind: MapProviderKind.osm, urlTemplate: osmUrlTemplate, attribution: osmAttribution);

  /// Only https templates with the three tile placeholders are drawn; anything else is treated as missing.
  static bool _usable(String url) => url.startsWith('https://') && url.contains('{z}') && url.contains('{x}') && url.contains('{y}');

  final MapProviderKind kind;
  final String urlTemplate;
  final String attribution;
  final List<String> subdomains;
  final int maxZoom;

  /// The server's own fallback; OSM when it gives none.
  final String? fallbackUrlTemplate;

  /// What a tile that fails on [urlTemplate] is fetched from: the server's fallback, or OSM — never the same URL.
  String? get effectiveFallback {
    final f = fallbackUrlTemplate ?? osmUrlTemplate;
    return f == urlTemplate ? null : f;
  }

  /// The attribution line under the map: the provider's, plus OSM's when OSM tiles may be drawn as fallback.
  String get attributionLine {
    final parts = [if (attribution.isNotEmpty) attribution, if (effectiveFallback == osmUrlTemplate && attribution != osmAttribution) osmAttribution];
    return parts.join(' · ');
  }

  @override
  bool operator ==(Object other) =>
      other is MapProviderConfig &&
      other.kind == kind &&
      other.urlTemplate == urlTemplate &&
      other.attribution == attribution &&
      other.maxZoom == maxZoom &&
      other.fallbackUrlTemplate == fallbackUrlTemplate &&
      other.subdomains.join(',') == subdomains.join(',');

  @override
  int get hashCode => Object.hash(kind, urlTemplate, attribution, maxZoom, fallbackUrlTemplate, subdomains.join(','));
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

  static TileProvider? _provider;

  /// One provider (and one cache) for every map of the app.
  static TileProvider get provider => _provider ??= NetworkTileProvider(
    cachingProvider: BuiltInMapCachingProvider.getOrCreateInstance(maxCacheSize: tileCacheBytes, overrideFreshAge: tileFreshAge),
  );

  @override
  Widget build(BuildContext context) => TileLayer(
    urlTemplate: config.urlTemplate,
    fallbackUrl: config.effectiveFallback,
    subdomains: config.subdomains,
    maxNativeZoom: config.maxZoom,
    userAgentPackageName: 'bd.asharalo.field',
    tileProvider: provider,
  );
}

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
