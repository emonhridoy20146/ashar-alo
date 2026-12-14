import 'dart:math' as math;

import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import 'map_tiles.dart';

/// Pure rules of the offline area download (FR-MF-328): which tiles an area needs, how big the area is, and whether
/// the office's `MapConfig.offline` policy lets this phone download it. Nothing here touches the network or the cache.

/// At most this many tiles in one download, whatever the policy says.
const offlineTileCap = 3000;

/// Tiles fetched per second at most, whatever the server allows (the server's `offline.maxRequestsPerSecond`,
/// default 2, is used when lower).
const offlineTilesPerSecond = 16;

/// The pause between two tiles fetched from the network at the app's ceiling.
const offlineTileInterval = Duration(microseconds: 1000000 ~/ offlineTilesPerSecond);

/// The pause between two network fetches under [policy]: `1 s / maxRequestsPerSecond` (default 2 a second), never
/// faster than [offlineTilesPerSecond].
Duration offlineIntervalFor(MapOfflinePolicy policy) => Duration(microseconds: 1000000 ~/ policy.requestsPerSecond(offlineTilesPerSecond));

/// Most tiles one download may hold under [policy]: the server's `offline.maxTiles`, never above [offlineTileCap].
int offlineCapFor(MapOfflinePolicy policy) => math.min(offlineTileCap, policy.maxTiles ?? offlineTileCap);

/// The lowest zoom saved: a whole upazila in view (the app opens maps at 12). Lower zooms are a few tiles each and
/// the officer never works at them.
const offlineMinZoom = 10;

/// A raster tile is about this big on average (OSM PNG, rural area); only for the "about N MB" hint.
const offlineAvgTileBytes = 15 * 1000;

/// Room kept around the members' pins when the area is made from them.
const offlinePinPaddingM = 300.0;

/// Web Mercator's latitude limit: tiles do not exist beyond it.
const _maxMercatorLat = 85.05112878;

/// Tile column of [lng] at zoom [z] (slippy-map numbering, x grows east).
int tileX(double lng, int z) {
  final n = 1 << z;
  final x = ((lng + 180.0) / 360.0 * n).floor();
  return x.clamp(0, n - 1);
}

/// Tile row of [lat] at zoom [z] (y grows south).
int tileY(double lat, int z) {
  final n = 1 << z;
  final l = lat.clamp(-_maxMercatorLat, _maxMercatorLat) * math.pi / 180.0;
  final y = ((1.0 - math.log(math.tan(l) + 1.0 / math.cos(l)) / math.pi) / 2.0 * n).floor();
  return y.clamp(0, n - 1);
}

/// The tiles of one zoom that cover an area: an inclusive rectangle of columns and rows.
class TileRange {
  const TileRange({required this.z, required this.minX, required this.maxX, required this.minY, required this.maxY});
  final int z;
  final int minX;
  final int maxX;
  final int minY;
  final int maxY;

  int get count => (maxX - minX + 1) * (maxY - minY + 1);

  Iterable<TileCoordinates> get tiles sync* {
    for (var y = minY; y <= maxY; y++) {
      for (var x = minX; x <= maxX; x++) {
        yield TileCoordinates(x, y, z);
      }
    }
  }

  @override
  String toString() => 'TileRange(z$z x$minX..$maxX y$minY..$maxY)';
}

/// The tiles of zoom [z] that cover [area] (north-west tile to south-east tile, both included).
TileRange tileRangeFor(LatLngBounds area, int z) => TileRange(
  z: z,
  minX: tileX(area.west, z),
  maxX: tileX(area.east, z),
  minY: tileY(area.north, z),
  maxY: tileY(area.south, z),
);

/// How many tiles cover [area] from [minZoom] to [maxZoom] (both included); 0 when the range is empty.
int countTiles(LatLngBounds area, int minZoom, int maxZoom) {
  var n = 0;
  for (var z = minZoom; z <= maxZoom; z++) {
    n += tileRangeFor(area, z).count;
  }
  return n;
}

/// Every tile that covers [area] from [minZoom] to [maxZoom], lowest zoom first (so a cancelled download still has
/// the overview zooms).
Iterable<TileCoordinates> enumerateTiles(LatLngBounds area, int minZoom, int maxZoom) sync* {
  for (var z = minZoom; z <= maxZoom; z++) {
    yield* tileRangeFor(area, z).tiles;
  }
}

/// The surface of [area] on the earth in km² (a spherical lat/lng rectangle: R² · Δλ · |sin φN − sin φS|).
double areaKm2(LatLngBounds area) {
  const r = 6371.0088;
  double rad(double d) => d * math.pi / 180.0;
  final dLng = rad(area.east - area.west).abs();
  final band = (math.sin(rad(area.north)) - math.sin(rad(area.south))).abs();
  return r * r * dLng * band;
}

/// The rectangle around [pins] with [paddingM] metres of room on every side; null when there is no pin.
LatLngBounds? boundsAroundPins(Iterable<LatLng> pins, {double paddingM = offlinePinPaddingM}) {
  if (pins.isEmpty) return null;
  var s = 90.0, n = -90.0, w = 180.0, e = -180.0;
  for (final p in pins) {
    s = math.min(s, p.latitude);
    n = math.max(n, p.latitude);
    w = math.min(w, p.longitude);
    e = math.max(e, p.longitude);
  }
  final dLat = paddingM / 111320.0;
  final midLat = (s + n) / 2 * math.pi / 180.0;
  final dLng = paddingM / (111320.0 * math.max(math.cos(midLat), 0.01));
  return LatLngBounds(LatLng((s - dLat).clamp(-90.0, 90.0), (w - dLng).clamp(-180.0, 180.0)), LatLng((n + dLat).clamp(-90.0, 90.0), (e + dLng).clamp(-180.0, 180.0)));
}

/// Why an area cannot be downloaded.
enum OfflineRefusal {
  /// The office has not allowed area downloads (`offline.allowed` false or missing, no `downloadUrl`, or a
  /// `downloadUrl` that is not the map the phone draws).
  notAllowed,

  /// No area: no visible map and no member pin.
  noArea,

  /// Larger than `offline.maxAreaKm2`.
  tooLarge,

  /// Even the lowest zoom alone needs more than [offlineTileCap] tiles.
  tooManyTiles,
}

/// What a download of one area would be: its size, its zooms and its tile count, or why it is refused.
class OfflinePlan {
  const OfflinePlan({required this.areaKm2, required this.minZoom, required this.maxZoom, required this.tileCount, this.refusal, this.zoomCut = false, this.maxAreaKm2});
  final double areaKm2;
  final int minZoom;
  final int maxZoom;
  final int tileCount;
  final OfflineRefusal? refusal;

  /// The top zoom was lowered to keep the download under [offlineTileCap].
  final bool zoomCut;

  /// The office's limit, for the refusal message.
  final double? maxAreaKm2;

  bool get ok => refusal == null;

  /// About how many bytes the tiles take (for the Wi-Fi hint only).
  int get approxBytes => tileCount * offlineAvgTileBytes;
}

/// Plans the download of [area] under [config]'s offline policy (FR-MF-328):
/// refused unless `offline.allowed` with a `downloadUrl` equal to the drawn template; refused when the area is larger than `offline.maxAreaKm2`; zooms from
/// [offlineMinZoom] (never below the provider's `minZoom`, never above the top zoom) up to `offline.maxZoom` and never above the provider's
/// `maxZoom`; the top zoom comes down one at a time until the tiles fit in the smaller of [cap] and the server's `maxTiles`, refused when even the lowest zoom
/// does not fit.
OfflinePlan planOfflineArea({required LatLngBounds? area, required MapProviderConfig config, int? cap}) {
  final policy = config.offline;
  final limitTiles = math.min(cap ?? offlineTileCap, offlineCapFor(policy));
  final top = math.min(policy.maxZoom ?? config.maxZoom, config.maxZoom);
  // A provider whose top zoom is under [offlineMinZoom] still gets its own zooms.
  final low = math.min(math.max(offlineMinZoom, config.minZoom), top);
  if (!config.canSaveOffline) return OfflinePlan(areaKm2: 0, minZoom: low, maxZoom: top, tileCount: 0, refusal: OfflineRefusal.notAllowed);
  if (area == null) return OfflinePlan(areaKm2: 0, minZoom: low, maxZoom: top, tileCount: 0, refusal: OfflineRefusal.noArea);
  final km2 = areaKm2(area);
  final limit = policy.maxAreaKm2;
  if (limit != null && km2 > limit) {
    return OfflinePlan(areaKm2: km2, minZoom: low, maxZoom: top, tileCount: 0, refusal: OfflineRefusal.tooLarge, maxAreaKm2: limit);
  }
  var z = top;
  var n = countTiles(area, low, z);
  while (n > limitTiles && z > low) {
    z--;
    n = countTiles(area, low, z);
  }
  if (n > limitTiles) return OfflinePlan(areaKm2: km2, minZoom: low, maxZoom: z, tileCount: n, refusal: OfflineRefusal.tooManyTiles, maxAreaKm2: limit);
  return OfflinePlan(areaKm2: km2, minZoom: low, maxZoom: z, tileCount: n, zoomCut: z < top, maxAreaKm2: limit);
}
