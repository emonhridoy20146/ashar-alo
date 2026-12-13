import 'dart:convert';

import 'package:ashar_alo/core/api/api_models.dart';
import 'package:ashar_alo/core/map/map_tiles.dart';
import 'package:flutter_test/flutter_test.dart';

/// FR-MF-325: field-api's MapConfig (contract 1.95.0, same shape on the coming MF route), the fallback to OSM, the
/// older tileProvider until that route exists, and what is kept for offline starts.
void main() {
  const osmFallback = {'provider': 'osm', 'tileUrl': osmUrlTemplate, 'styleUrl': null, 'attribution': osmAttribution, 'minZoom': 0, 'maxZoom': 19};
  const barikoi = {
    'client': 'app',
    'configuredProvider': 'barikoi',
    'provider': 'barikoi',
    'tileUrl': 'https://map.barikoi.example/tiles/{z}/{x}/{y}.png?key=public',
    'styleUrl': null,
    'attribution': '© Barikoi',
    'minZoom': 4,
    'maxZoom': 20,
    'problem': null,
    'offline': {'allowed': true, 'maxAreaKm2': 25, 'maxZoom': 17},
    'fallback': osmFallback,
  };

  test('a raster provider is drawn, with its zooms, its offline rule and OSM as the fallback', () {
    final c = MapProviderConfig.fromMapConfig(barikoi);
    expect(c.kind, MapProviderKind.barikoi);
    expect(c.urlTemplate, barikoi['tileUrl']);
    expect((c.minZoom, c.maxZoom), (4, 20));
    expect(c.offline, const MapOfflinePolicy(allowed: true, maxAreaKm2: 25, maxZoom: 17));
    expect(c.effectiveFallback, osmUrlTemplate);
    expect(c.attributionLine, '© Barikoi · $osmAttribution');
    expect(c.problem, isNull);
  });

  test('a problem or a style-only provider: the fallback is drawn and the problem kept', () {
    for (final j in [
      {...barikoi, 'provider': 'osm', 'tileUrl': null, 'problem': 'KEY_MISSING'},
      {...barikoi, 'provider': 'maptiler', 'tileUrl': null, 'styleUrl': 'https://api.maptiler.example/style.json'},
      {...barikoi, 'tileUrl': 'http://insecure.example/{z}/{x}/{y}.png'},
    ]) {
      final c = MapProviderConfig.fromMapConfig(j);
      expect(c.urlTemplate, osmUrlTemplate, reason: '$j');
      expect(c.kind, MapProviderKind.osm);
      expect(c.effectiveFallback, isNull, reason: 'OSM never falls back to itself');
      expect(c.attributionLine, osmAttribution);
      expect(c.problem, j['problem']);
    }
  });

  test('no fallback in the answer: OSM; offline is off unless allowed', () {
    final c = MapProviderConfig.fromMapConfig({'provider': 'custom', 'tileUrl': 'https://t.example/{z}/{x}/{y}.png', 'attribution': '© T'});
    expect(c.kind, MapProviderKind.custom);
    expect(c.effectiveFallback, osmUrlTemplate);
    expect(c.offline.allowed, isFalse);
    expect(MapProviderConfig.fromMapConfig(const {}).urlTemplate, osmUrlTemplate);
  });

  test('until the MF route exists: the older tileProvider, else OSM', () {
    const older = TileProviderConfig(urlTemplate: 'https://tiles.example/{z}/{x}/{y}.png', attribution: '© Example', subdomains: ['a', 'b']);
    final c = MapProviderConfig.fromTileProvider(older);
    expect((c.kind, c.urlTemplate), (MapProviderKind.custom, older.urlTemplate));
    expect(c.subdomains, ['a', 'b']);
    expect(c.attributionLine, '© Example · $osmAttribution');
    expect(MapProviderConfig.fromTileProvider(null), MapProviderConfig.osm);
    expect(MapProviderConfig.fromTileProvider(TileProviderConfig.osmDev).kind, MapProviderKind.osm);
  });

  test('stored and read back unchanged; garbage or nothing stored gives null', () {
    for (final c in [
      MapProviderConfig.fromMapConfig(barikoi),
      MapProviderConfig.fromTileProvider(const TileProviderConfig(urlTemplate: 'https://tiles.example/{z}/{x}/{y}.png', attribution: '© E', subdomains: ['a'])),
      MapProviderConfig.osm,
    ]) {
      expect(MapProviderConfig.fromStored(jsonEncode(c.toJson())), c);
    }
    expect(MapProviderConfig.fromStored(null), isNull);
    expect(MapProviderConfig.fromStored('not json'), isNull);
    expect(MapProviderConfig.fromStored('[1,2]'), isNull);
    expect(MapProviderConfig.fromStored(jsonEncode({'provider': 'custom', 'tileUrl': 'ftp://x'})), isNull);
  });

  test('tiles stay fresh on the phone for a field month', () {
    expect(tileFreshAge, const Duration(days: 30));
    expect(tileCacheBytes, greaterThan(100 * 1000 * 1000));
  });
}
