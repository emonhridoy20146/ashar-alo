import 'package:ashar_alo/core/map/offline_area.dart';
import 'package:ashar_alo/core/map/tile_warmer.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_test/flutter_test.dart';

/// FR-MF-328: the download loop — fresh tiles skipped, the network throttled, cancel between tiles, failures counted.
void main() {
  List<TileCoordinates> tiles(int n) => [for (var i = 0; i < n; i++) TileCoordinates(i, 0, 14)];

  test('fresh tiles are kept without a fetch or a wait; others are fetched with a pause between them', () async {
    final fetched = <int>[];
    final waits = <Duration>[];
    final progress = <WarmProgress>[];
    final r = await warmTiles(
      tiles: tiles(6),
      isFresh: (t) async => t.x.isEven,
      fetch: (t) async {
        fetched.add(t.x);
        return true;
      },
      cancelled: () => false,
      onProgress: progress.add,
      wait: (d) async => waits.add(d),
    );
    expect(fetched, [1, 3, 5]);
    // A pause before every network fetch but the first: ≤ 16 a second.
    expect(waits, [offlineTileInterval, offlineTileInterval]);
    expect(r.cancelled, isFalse);
    expect((r.progress.fetched, r.progress.kept, r.progress.failed, r.progress.done, r.progress.total), (3, 3, 0, 6, 6));
    expect(progress.first.done, 0);
    expect(progress.last.ratio, 1);
    expect([for (final p in progress) p.done], [0, 1, 2, 3, 4, 5, 6]);
  });

  test('a failed or throwing fetch is counted as failed and the download goes on', () async {
    final r = await warmTiles(
      tiles: tiles(4),
      isFresh: (t) async => t.x == 3 ? throw StateError('cache read') : false,
      fetch: (t) async {
        if (t.x == 1) throw StateError('network');
        return t.x != 2;
      },
      cancelled: () => false,
      wait: (_) async {},
    );
    expect((r.progress.fetched, r.progress.failed, r.progress.kept), (2, 2, 0));
  });

  test('cancel stops before the next tile and keeps what came in', () async {
    var stop = false;
    var calls = 0;
    final r = await warmTiles(
      tiles: tiles(10),
      isFresh: (_) async => false,
      fetch: (t) async {
        calls++;
        if (calls == 3) stop = true;
        return true;
      },
      cancelled: () => stop,
      wait: (_) async {},
    );
    expect(r.cancelled, isTrue);
    expect(calls, 3);
    expect(r.progress.fetched, 3);
    expect(r.progress.total, 10);
  });

  test('never more than the 3,000-tile cap, whatever is passed in', () async {
    var calls = 0;
    final r = await warmTiles(
      tiles: tiles(offlineTileCap + 25),
      isFresh: (_) async => false,
      fetch: (_) async {
        calls++;
        return true;
      },
      cancelled: () => false,
      wait: (_) async {},
    );
    expect(calls, offlineTileCap);
    expect(r.progress.total, offlineTileCap);
  });

  test('an empty list ends at once, complete', () async {
    final r = await warmTiles(tiles: const [], isFresh: (_) async => false, fetch: (_) async => true, cancelled: () => false);
    expect(r.cancelled, isFalse);
    expect(r.progress.ratio, 1);
  });
}
