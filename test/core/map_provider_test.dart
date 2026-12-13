import 'dart:convert';

import 'package:ashar_alo/core/api/api_models.dart';
import 'package:ashar_alo/core/map/map_tiles.dart';
import 'package:flutter_test/flutter_test.dart';

/// FR-MF-325: which tile service every map draws with, what it falls back to, and what is kept for offline starts.
void main() {
  const barikoi = {
    'kind': 'barikoi',
    'urlTemplate': 'https://map.barikoi.example/styles/osm/{z}/{x}/{y}.png?key=public',
    'attribution': '© Barikoi',
    'maxZoom': 20,
  };

  test('nothing from the server: OSM', () {
    final c = MapProviderConfig.fromAppConfig(null, null);
    expect(c, MapProviderConfig.osm);
    expect(c.effectiveFallback, isNull, reason: 'OSM never falls back to itself');
    expect(c.attributionLine, osmAttribution);
  });

  test('the office provider is used, OSM is its fallback and is credited', () {
    final c = MapProviderConfig.fromAppConfig(barikoi, null);
    expect(c.kind, MapProviderKind.barikoi);
    expect(c.urlTemplate, barikoi['urlTemplate']);
    expect(c.maxZoom, 20);
    expect(c.effectiveFallback, osmUrlTemplate);
    expect(c.attributionLine, '© Barikoi · $osmAttribution');
  });

  test('a server fallback wins over OSM', () {
    final c = MapProviderConfig.fromAppConfig({...barikoi, 'fallbackUrlTemplate': 'https://tiles.example/{z}/{x}/{y}.png'}, null);
    expect(c.effectiveFallback, 'https://tiles.example/{z}/{x}/{y}.png');
    expect(c.attributionLine, '© Barikoi');
  });

  test('an unusable mapProvider falls back to the older tileProvider, then OSM', () {
    const older = TileProviderConfig(urlTemplate: 'https://tiles.example/{z}/{x}/{y}.png', attribution: '© Example', subdomains: ['a', 'b']);
    for (final bad in [
      {'kind': 'google'}, // no URL (a provider the app cannot draw yet)
      {'kind': 'custom', 'urlTemplate': 'http://insecure.example/{z}/{x}/{y}.png'},
      {'kind': 'custom', 'urlTemplate': 'https://no-placeholders.example/tile.png'},
    ]) {
      final c = MapProviderConfig.fromAppConfig(bad, older);
      expect(c.urlTemplate, older.urlTemplate, reason: '$bad');
      expect(c.kind, MapProviderKind.custom);
      expect(c.subdomains, ['a', 'b']);
      expect(MapProviderConfig.fromAppConfig(bad, null), MapProviderConfig.osm, reason: '$bad');
    }
  });

  test('unknown kind reads as OSM kind; zoom is kept in range', () {
    final c = MapProviderConfig.fromAppConfig({'kind': 'mystery', 'urlTemplate': osmUrlTemplate, 'maxZoom': 40}, null);
    expect(c.kind, MapProviderKind.osm);
    expect(c.maxZoom, 22);
    expect(c.attribution, osmAttribution);
  });

  test('stored and read back unchanged; garbage or nothing stored gives null', () {
    final c = MapProviderConfig.fromAppConfig({...barikoi, 'subdomains': ['a'], 'fallbackUrlTemplate': 'https://tiles.example/{z}/{x}/{y}.png'}, null);
    expect(MapProviderConfig.fromStored(jsonEncode(c.toJson())), c);
    expect(MapProviderConfig.fromStored(jsonEncode(MapProviderConfig.osm.toJson())), MapProviderConfig.osm);
    expect(MapProviderConfig.fromStored(null), isNull);
    expect(MapProviderConfig.fromStored('not json'), isNull);
    expect(MapProviderConfig.fromStored('[1,2]'), isNull);
    expect(MapProviderConfig.fromStored(jsonEncode({'kind': 'custom', 'urlTemplate': 'ftp://x'})), isNull);
  });

  test('app-config carries mapProvider through', () {
    final cfg = AppConfig.fromJson({'minVersion': '0.1.0', 'mapProvider': barikoi});
    expect(cfg.mapProvider, barikoi);
    expect(AppConfig.fromJson({'minVersion': '0.1.0'}).mapProvider, isNull);
  });

  test('tiles stay fresh on the phone for a field month', () {
    expect(tileFreshAge, const Duration(days: 30));
    expect(tileCacheBytes, greaterThan(100 * 1000 * 1000));
  });
}
