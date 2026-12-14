import 'package:ashar_alo/core/map/map_tiles.dart';
import 'package:ashar_alo/core/map/offline_area.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';

/// FR-MF-328: the tile and area maths of the offline area download, and the office policy around it.
void main() {
  // About 2.2 km × 2.2 km around Galachipa (the app's default map centre).
  final small = LatLngBounds(const LatLng(22.154, 90.416), const LatLng(22.174, 90.436));

  MapProviderConfig cfg({bool allowed = true, double? maxAreaKm2, int? offlineMax, int maxZoom = 19, int minZoom = 0, int? maxTiles, int? rate}) => MapProviderConfig(
    kind: MapProviderKind.osm,
    urlTemplate: osmUrlTemplate,
    attribution: osmAttribution,
    minZoom: minZoom,
    maxZoom: maxZoom,
    offline: MapOfflinePolicy(allowed: allowed, maxAreaKm2: maxAreaKm2, maxZoom: offlineMax, downloadUrl: allowed ? osmUrlTemplate : null, maxTiles: maxTiles, maxRequestsPerSecond: rate),
  );

  group('tile numbers', () {
    test('zoom 0 is one tile; the corners of the world clamp to the edge tiles', () {
      expect(tileX(-180, 0), 0);
      expect(tileX(180, 0), 0);
      expect(tileY(85.0511, 0), 0);
      expect(tileX(180, 3), 7);
      expect(tileY(-89, 3), 7);
      expect(tileY(89, 3), 0);
    });

    test('known tiles: Greenwich at zoom 1, Dhaka at zoom 10 and 16', () {
      expect(tileX(0, 1), 1);
      expect(tileY(0, 1), 1);
      // Dhaka (23.8103 N, 90.4125 E), checked against the OSM slippy-map formula.
      expect(tileX(90.4125, 10), 769);
      expect(tileY(23.8103, 10), 442);
      expect(tileX(90.4125, 16), 49227);
      expect(tileY(23.8103, 16), 28303);
    });
  });

  group('tile ranges and counts', () {
    test('a range runs north-west to south-east, both included', () {
      final r = tileRangeFor(small, 14);
      expect(r.minX, lessThanOrEqualTo(r.maxX));
      expect(r.minY, lessThanOrEqualTo(r.maxY));
      expect(r.minY, tileY(small.north, 14));
      expect(r.maxY, tileY(small.south, 14));
      expect(r.count, (r.maxX - r.minX + 1) * (r.maxY - r.minY + 1));
      expect(r.tiles.length, r.count);
    });

    test('enumerated tiles match the count, lowest zoom first, no duplicates', () {
      final tiles = enumerateTiles(small, 10, 16).toList();
      expect(tiles.length, countTiles(small, 10, 16));
      expect(tiles.toSet().length, tiles.length);
      expect(tiles.first.z, 10);
      expect(tiles.last.z, 16);
      for (var i = 1; i < tiles.length; i++) {
        expect(tiles[i].z, greaterThanOrEqualTo(tiles[i - 1].z));
      }
    });

    test('a point area is one tile a zoom; an empty zoom range is none', () {
      final dot = LatLngBounds(const LatLng(22.16, 90.42), const LatLng(22.16, 90.42));
      expect(countTiles(dot, 10, 16), 7);
      expect(countTiles(small, 16, 15), 0);
    });

    test('each zoom step about quadruples the tiles of a wide area', () {
      final wide = LatLngBounds(const LatLng(22.0, 90.2), const LatLng(22.4, 90.6));
      final z13 = tileRangeFor(wide, 13).count, z14 = tileRangeFor(wide, 14).count;
      expect(z14 / z13, inInclusiveRange(3.5, 4.5));
    });
  });

  group('area', () {
    test('one degree square at the equator is about 12,364 km²', () {
      final sq = LatLngBounds(const LatLng(0, 0), const LatLng(1, 1));
      expect(areaKm2(sq), closeTo(12364, 15));
    });

    test('the small Galachipa box is about 4.6 km² (shrinks with latitude)', () {
      expect(areaKm2(small), closeTo(4.58, 0.05));
      final sameDegreesNorth = LatLngBounds(const LatLng(60.0, 90.416), const LatLng(60.02, 90.436));
      expect(areaKm2(sameDegreesNorth), lessThan(areaKm2(small)));
    });

    test('a point has no area', () {
      expect(areaKm2(LatLngBounds(const LatLng(22.16, 90.42), const LatLng(22.16, 90.42))), 0);
    });
  });

  group('area around pins', () {
    test('null without pins; padded on every side with them', () {
      expect(boundsAroundPins(const []), isNull);
      final b = boundsAroundPins(const [LatLng(22.16, 90.42), LatLng(22.17, 90.43)], paddingM: 300)!;
      expect(b.south, closeTo(22.16 - 300 / 111320, 1e-6));
      expect(b.north, closeTo(22.17 + 300 / 111320, 1e-6));
      expect(b.west, lessThan(90.42));
      expect(b.east, greaterThan(90.43));
      // About 300 m of longitude at this latitude.
      expect((90.42 - b.west) * 111320 * 0.9258, closeTo(300, 3));
    });
  });

  group('plan', () {
    test('refused when allowed but the server names no downloadUrl, or a URL other than the map drawn (contract 1.101.0)', () {
      const noUrl = MapProviderConfig(
        kind: MapProviderKind.osm,
        urlTemplate: osmUrlTemplate,
        attribution: osmAttribution,
        offline: MapOfflinePolicy(allowed: true, maxZoom: 16),
      );
      expect(noUrl.canSaveOffline, isFalse);
      expect(planOfflineArea(area: small, config: noUrl).refusal, OfflineRefusal.notAllowed);
      const other = MapProviderConfig(
        kind: MapProviderKind.custom,
        urlTemplate: 'https://tiles.example.org/{z}/{x}/{y}.png',
        attribution: 'x',
        offline: MapOfflinePolicy(allowed: true, maxZoom: 16, downloadUrl: osmUrlTemplate),
      );
      expect(other.canSaveOffline, isFalse, reason: 'saved tiles must land where the maps read');
      expect(planOfflineArea(area: small, config: other).refusal, OfflineRefusal.notAllowed);
      expect(cfg().canSaveOffline, isTrue);
    });

    test("the server's maxTiles lowers the cap (never above 3,000)", () {
      final full = planOfflineArea(area: small, config: cfg(offlineMax: 16));
      expect(full.ok, isTrue);
      final limit = full.tileCount ~/ 2;
      final p = planOfflineArea(area: small, config: cfg(offlineMax: 16, maxTiles: limit));
      expect(p.ok, isTrue);
      expect(p.tileCount, lessThanOrEqualTo(limit));
      expect(p.zoomCut, isTrue);
      expect(offlineCapFor(const MapOfflinePolicy(maxTiles: 20000)), offlineTileCap);
      expect(offlineCapFor(const MapOfflinePolicy(maxTiles: 500)), 500);
      expect(offlineCapFor(const MapOfflinePolicy()), offlineTileCap);
    });

    test("the download rate is the server's maxRequestsPerSecond (default 2), never above 16 a second", () {
      expect(offlineIntervalFor(const MapOfflinePolicy()), const Duration(milliseconds: 500));
      expect(offlineIntervalFor(const MapOfflinePolicy(maxRequestsPerSecond: 5)), const Duration(milliseconds: 200));
      expect(offlineIntervalFor(const MapOfflinePolicy(maxRequestsPerSecond: 100)), offlineTileInterval);
    });

    test('refused when the office has not allowed downloads', () {
      final p = planOfflineArea(area: small, config: cfg(allowed: false));
      expect(p.ok, isFalse);
      expect(p.refusal, OfflineRefusal.notAllowed);
    });

    test('refused without an area', () {
      expect(planOfflineArea(area: null, config: cfg()).refusal, OfflineRefusal.noArea);
    });

    test('refused when larger than offline.maxAreaKm2; allowed at the limit', () {
      final km2 = areaKm2(small);
      final p = planOfflineArea(area: small, config: cfg(maxAreaKm2: km2 - 0.01, offlineMax: 16));
      expect(p.refusal, OfflineRefusal.tooLarge);
      expect(p.maxAreaKm2, km2 - 0.01);
      expect(planOfflineArea(area: small, config: cfg(maxAreaKm2: km2 + 0.01, offlineMax: 16)).ok, isTrue);
    });

    test('zooms from 10 to offline.maxZoom, never above the provider maxZoom', () {
      final p = planOfflineArea(area: small, config: cfg(offlineMax: 16));
      expect(p.ok, isTrue);
      expect((p.minZoom, p.maxZoom), (10, 16));
      expect(p.tileCount, countTiles(small, 10, 16));
      expect(p.zoomCut, isFalse);
      final capped = planOfflineArea(area: small, config: cfg(offlineMax: 18, maxZoom: 15));
      expect(capped.maxZoom, 15);
      // No offline.maxZoom: the provider's.
      expect(planOfflineArea(area: small, config: cfg(maxZoom: 15)).maxZoom, 15);
    });

    test('the lowest zoom follows a provider minZoom above 10 and a provider maxZoom below it', () {
      expect(planOfflineArea(area: small, config: cfg(minZoom: 12, offlineMax: 16)).minZoom, 12);
      final low = planOfflineArea(area: small, config: cfg(maxZoom: 8));
      expect((low.minZoom, low.maxZoom), (8, 8));
      expect(low.ok, isTrue);
    });

    test('the top zoom comes down until the tiles fit the 3,000 cap', () {
      final wide = LatLngBounds(const LatLng(22.0, 90.2), const LatLng(22.4, 90.6));
      final p = planOfflineArea(area: wide, config: cfg(offlineMax: 18));
      expect(p.ok, isTrue);
      expect(p.zoomCut, isTrue);
      expect(p.tileCount, lessThanOrEqualTo(offlineTileCap));
      expect(countTiles(wide, 10, p.maxZoom + 1), greaterThan(offlineTileCap));
    });

    test('refused when even the lowest zoom alone is over the cap', () {
      final country = LatLngBounds(const LatLng(20.5, 88.0), const LatLng(26.6, 92.7));
      final p = planOfflineArea(area: country, config: cfg(offlineMax: 16), cap: 50);
      expect(p.refusal, OfflineRefusal.tooManyTiles);
      expect(p.maxZoom, p.minZoom);
    });

    test('the size hint is tiles × the average tile', () {
      final p = planOfflineArea(area: small, config: cfg(offlineMax: 16));
      expect(p.approxBytes, p.tileCount * offlineAvgTileBytes);
    });

    test('16 tiles a second at most', () {
      expect(offlineTileInterval * offlineTilesPerSecond, const Duration(seconds: 1));
    });
  });
}
