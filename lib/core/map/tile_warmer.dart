import 'dart:async';

import 'package:flutter/painting.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'map_tiles.dart';
import 'offline_area.dart';

/// How far a download has come: tiles handled out of [total], of them [fetched] from the network, [kept] already on
/// the phone and fresh, [failed] not received.
class WarmProgress {
  const WarmProgress({required this.total, this.fetched = 0, this.kept = 0, this.failed = 0});
  final int total;
  final int fetched;
  final int kept;
  final int failed;

  int get done => fetched + kept + failed;
  double get ratio => total <= 0 ? 1 : (done / total).clamp(0.0, 1.0);

  WarmProgress _add({int fetched = 0, int kept = 0, int failed = 0}) =>
      WarmProgress(total: total, fetched: this.fetched + fetched, kept: this.kept + kept, failed: this.failed + failed);
}

/// The end of a download: what came in, and whether it was stopped before the last tile.
class WarmResult {
  const WarmResult({required this.progress, required this.cancelled});
  final WarmProgress progress;
  final bool cancelled;
}

/// The download loop (FR-MF-328), without any network or cache of its own so it can be tested: tiles are handled
/// one after another; a tile [isFresh] reports is skipped at once; every other one is [fetch]ed, with [wait] of
/// [interval] before each network fetch after the first (≤ [offlineTilesPerSecond] a second). [cancelled] is asked
/// before every tile. At most [cap] tiles (never above [offlineTileCap]) are handled, whatever is passed in.
Future<WarmResult> warmTiles({
  required List<TileCoordinates> tiles,
  required Future<bool> Function(TileCoordinates t) isFresh,
  required Future<bool> Function(TileCoordinates t) fetch,
  required bool Function() cancelled,
  void Function(WarmProgress p)? onProgress,
  Duration interval = offlineTileInterval,
  int cap = offlineTileCap,
  Future<void> Function(Duration d)? wait,
}) async {
  final limit = cap < offlineTileCap ? cap : offlineTileCap;
  final work = tiles.length > limit ? tiles.sublist(0, limit) : tiles;
  final pause = wait ?? (d) => Future<void>.delayed(d);
  var p = WarmProgress(total: work.length);
  onProgress?.call(p);
  var fetchedOnce = false;
  for (final t in work) {
    if (cancelled()) return WarmResult(progress: p, cancelled: true);
    bool fresh;
    try {
      fresh = await isFresh(t);
    } catch (_) {
      fresh = false;
    }
    if (fresh) {
      p = p._add(kept: 1);
      onProgress?.call(p);
      continue;
    }
    if (fetchedOnce) await pause(interval);
    if (cancelled()) return WarmResult(progress: p, cancelled: true);
    fetchedOnce = true;
    bool ok;
    try {
      ok = await fetch(t);
    } catch (_) {
      ok = false;
    }
    p = ok ? p._add(fetched: 1) : p._add(failed: 1);
    onProgress?.call(p);
  }
  return WarmResult(progress: p, cancelled: false);
}

/// Puts tiles of an area into the phone's tile cache.
abstract class TileWarmer {
  /// Downloads [tiles] of [config] into the cache every map reads; [cancelled] stops it between two tiles.
  Future<WarmResult> warm({required MapProviderConfig config, required List<TileCoordinates> tiles, required bool Function() cancelled, void Function(WarmProgress p)? onProgress});
}

/// The real warmer: asks the app's own tile provider ([AloTileLayer.provider]) for each tile, with the same
/// [aloTileOptions] the maps draw with, and loads it the way a map does. flutter_map's network image provider then
/// reads the built-in cache first (a fresh tile costs no network), fetches the tile with the app's User-Agent and
/// writes it into the same [BuiltInMapCachingProvider] under the same URL. A tile only the fallback could give is
/// shown by maps as usual but not kept, as when a map draws it. The decoded picture is dropped from memory at once.
class ProviderTileWarmer implements TileWarmer {
  const ProviderTileWarmer();

  @override
  Future<WarmResult> warm({required MapProviderConfig config, required List<TileCoordinates> tiles, required bool Function() cancelled, void Function(WarmProgress p)? onProgress}) {
    final options = aloTileOptions(config);
    final provider = AloTileLayer.provider;
    final cache = provider.cachingProvider;
    return warmTiles(
      tiles: tiles,
      // The server's save rules (contract 1.101.0): its rate (default 2 a second) and its tile limit.
      interval: offlineIntervalFor(config.offline),
      cap: offlineCapFor(config.offline),
      cancelled: cancelled,
      onProgress: onProgress,
      isFresh: (t) async {
        if (cache == null || !cache.isSupported) return false;
        final hit = await cache.getTile(provider.getTileUrl(t, options));
        return hit != null && !hit.metadata.isStale;
      },
      fetch: (t) {
        final done = Completer<bool>();
        final image = provider.getImageWithCancelLoadingSupport(t, options, Completer<void>().future);
        final stream = image.resolve(ImageConfiguration.empty);
        late final ImageStreamListener listener;
        listener = ImageStreamListener(
          (info, _) {
            info.dispose();
            if (!done.isCompleted) done.complete(true);
          },
          onError: (_, _) {
            if (!done.isCompleted) done.complete(false);
          },
        );
        stream.addListener(listener);
        return done.future.timeout(const Duration(seconds: 30), onTimeout: () => false).whenComplete(() {
          stream.removeListener(listener);
          PaintingBinding.instance.imageCache.evict(image);
        });
      },
    );
  }
}

/// The warmer the download screen uses (tests replace it).
final tileWarmerProvider = Provider<TileWarmer>((ref) => const ProviderTileWarmer());
