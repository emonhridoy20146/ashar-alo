import 'dart:async';

import 'package:ashar_alo/app/app.dart';
import 'package:ashar_alo/app/router.dart';
import 'package:ashar_alo/core/map/map_tiles.dart';
import 'package:ashar_alo/core/map/offline_area.dart';
import 'package:ashar_alo/core/map/tile_warmer.dart';
import 'package:ashar_alo/core/providers.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

/// A warmer without network: tiles with an even x count as already on the phone; [gate] holds every fetch until it
/// is completed (to press Stop mid-way).
class FakeWarmer implements TileWarmer {
  FakeWarmer({this.gate});
  Completer<void>? gate;
  List<TileCoordinates>? asked;
  MapProviderConfig? config;

  @override
  Future<WarmResult> warm({required MapProviderConfig config, required List<TileCoordinates> tiles, required bool Function() cancelled, void Function(WarmProgress p)? onProgress}) {
    asked = tiles;
    this.config = config;
    return warmTiles(
      tiles: tiles,
      isFresh: (t) async => t.x.isEven,
      fetch: (t) async {
        if (gate != null) await gate!.future;
        return true;
      },
      cancelled: cancelled,
      onProgress: onProgress,
      wait: (_) async {},
    );
  }
}

/// FR-MF-328: "এলাকার ম্যাপ নামিয়ে রাখুন" — hidden unless the office allows area downloads, refused over the area
/// limit, otherwise a download with progress, stop and a result, into the cache every map reads.
void main() {
  Future<void> settle(WidgetTester t, {int rounds = 8}) async {
    for (var i = 0; i < rounds; i++) {
      await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 30)));
      await t.pump(const Duration(milliseconds: 100));
    }
  }

  MapProviderConfig allowing({double? maxAreaKm2, int? maxZoom = 14}) => MapProviderConfig(
    kind: MapProviderKind.osm,
    urlTemplate: osmUrlTemplate,
    attribution: osmAttribution,
    offline: MapOfflinePolicy(allowed: true, maxAreaKm2: maxAreaKm2, maxZoom: maxZoom, downloadUrl: osmUrlTemplate, maxRequestsPerSecond: 2),
  );

  Future<Harness> open(WidgetTester t, {MapProviderConfig? config, FakeWarmer? warmer}) async {
    final h = Harness(extra: [tileWarmerProvider.overrideWithValue(warmer ?? FakeWarmer())]);
    await t.runAsync(h.signIn);
    if (config != null) h.read(mapProviderConfigProvider.notifier).state = config;
    t.view.physicalSize = const Size(412, 1200) * 2;
    t.view.devicePixelRatio = 2;
    addTearDown(t.view.reset);
    await t.pumpWidget(UncontrolledProviderScope(container: h.container, child: const FieldApp(watchConnectivity: false)));
    await settle(t);
    return h;
  }

  Future<void> close(WidgetTester t, Harness h) async {
    await t.pumpWidget(const SizedBox.shrink());
    h.container.dispose();
    await t.pump(const Duration(milliseconds: 50));
  }

  testWidgets('hidden on the map and in Settings while the office does not allow it (the demo default)', (t) async {
    final h = await open(t);
    expect(h.read(mapProviderConfigProvider).offline.allowed, isFalse);
    h.read(routerProvider).go('/map');
    await settle(t);
    expect(find.byKey(const Key('map-offline')), findsNothing);
    unawaited(h.read(routerProvider).push('/settings'));
    await settle(t);
    expect(find.byKey(const ValueKey('settings-offline-map')), findsNothing);
    expect(find.text('এলাকার ম্যাপ নামিয়ে রাখুন'), findsNothing);
    await close(t, h);
  });

  testWidgets('shown on the map and in Settings when allowed; the map passes the part in view', (t) async {
    final h = await open(t, config: allowing());
    h.read(routerProvider).go('/map');
    await settle(t);
    final button = find.byKey(const Key('map-offline'));
    expect(button, findsOneWidget);
    expect(t.getSize(button).height, greaterThanOrEqualTo(48));
    expect(find.bySemanticsLabel('এলাকার ম্যাপ নামিয়ে রাখুন'), findsOneWidget);
    await t.tap(button);
    await settle(t);
    expect(h.read(routerProvider).state.uri.path, '/map/offline');
    expect(find.text('ম্যাপে দেখা অংশ'), findsOneWidget);
    h.read(routerProvider).pop();
    await settle(t);
    unawaited(h.read(routerProvider).push('/settings'));
    await settle(t);
    final row = find.byKey(const ValueKey('settings-offline-map'));
    await t.scrollUntilVisible(row, 200, scrollable: find.byType(Scrollable).first);
    expect(row, findsOneWidget);
    await t.tap(row);
    await settle(t);
    expect(h.read(routerProvider).state.uri.path, '/map/offline');
    expect(find.text('শাখার সদস্যদের পিন ঘিরে'), findsOneWidget);
    await close(t, h);
  });

  testWidgets('around the pins: figures, Wi-Fi hint, then a download with its result', (t) async {
    final warmer = FakeWarmer();
    final h = await open(t, config: allowing(), warmer: warmer);
    unawaited(h.read(routerProvider).push('/map/offline'));
    await settle(t);
    expect(find.byKey(const Key('offline-wifi')), findsOneWidget);
    expect(find.byKey(const Key('offline-refused')), findsNothing);
    expect(find.byKey(const Key('offline-fig-area')), findsOneWidget);
    await t.tap(find.byKey(const Key('offline-start')));
    await settle(t);
    final asked = warmer.asked!;
    expect(asked, isNotEmpty);
    expect(asked.length, lessThanOrEqualTo(offlineTileCap));
    expect(asked.map((x) => x.z).toSet(), {10, 11, 12, 13, 14});
    expect(warmer.config!.offline.allowed, isTrue);
    expect(find.byKey(const Key('offline-result')), findsOneWidget);
    expect(find.textContaining('ম্যাপ নামানো শেষ'), findsOneWidget);
    expect(find.byKey(const Key('offline-progress')), findsOneWidget);
    expect(find.text('আবার নামান'), findsOneWidget);
    expect(t.takeException(), isNull);
    await close(t, h);
  });

  testWidgets('Stop ends the download between two tiles and says so', (t) async {
    final gate = Completer<void>();
    final warmer = FakeWarmer(gate: gate);
    final h = await open(t, config: allowing(), warmer: warmer);
    unawaited(h.read(routerProvider).push('/map/offline'));
    await settle(t);
    await t.tap(find.byKey(const Key('offline-start')));
    await settle(t, rounds: 3);
    expect(find.byKey(const Key('offline-cancel')), findsOneWidget);
    expect(find.byKey(const Key('offline-start')), findsNothing);
    expect(find.textContaining('এই পাতা ছেড়ে গেলে'), findsOneWidget);
    await t.tap(find.byKey(const Key('offline-cancel')));
    gate.complete();
    await settle(t);
    expect(find.textContaining('নামানো বন্ধ করা হয়েছে'), findsOneWidget);
    expect(find.byKey(const Key('offline-cancel')), findsNothing);
    await close(t, h);
  });

  testWidgets('allowed but without a downloadUrl (or another URL than the map drawn): stays hidden', (t) async {
    for (final policy in const [
      MapOfflinePolicy(allowed: true, maxAreaKm2: 500, maxZoom: 14),
      MapOfflinePolicy(allowed: true, maxAreaKm2: 500, maxZoom: 14, downloadUrl: 'https://tiles.example.org/{z}/{x}/{y}.png'),
    ]) {
      final h = await open(t, config: const MapProviderConfig(kind: MapProviderKind.osm, urlTemplate: osmUrlTemplate, attribution: osmAttribution).copyWithOffline(policy));
      h.read(routerProvider).go('/map');
      await settle(t);
      expect(find.byKey(const Key('map-offline')), findsNothing);
      await close(t, h);
    }
  });

  testWidgets("the screen says how long it takes at the server's rate and shows the provider's terms note", (t) async {
    const policy = MapOfflinePolicy(
      allowed: true,
      maxAreaKm2: 500,
      maxZoom: 14,
      downloadUrl: osmUrlTemplate,
      maxRequestsPerSecond: 2,
      termsNoteBn: 'শুধু কাজের এলাকা রাখুন।',
      termsNoteEn: 'Keep only your work area.',
    );
    final h = await open(t, config: const MapProviderConfig(kind: MapProviderKind.osm, urlTemplate: osmUrlTemplate, attribution: osmAttribution).copyWithOffline(policy));
    unawaited(h.read(routerProvider).push('/map/offline'));
    await settle(t);
    expect(find.byKey(const Key('offline-time')), findsOneWidget);
    expect(find.textContaining('মিনিট লাগবে'), findsOneWidget);
    expect(find.byKey(const Key('offline-terms')), findsOneWidget);
    expect(find.text('শুধু কাজের এলাকা রাখুন।'), findsOneWidget);
    await close(t, h);
  });

  testWidgets('larger than the office limit: refused in plain words, nothing to start', (t) async {
    final warmer = FakeWarmer();
    final h = await open(t, config: allowing(maxAreaKm2: 0.01), warmer: warmer);
    unawaited(h.read(routerProvider).push('/map/offline'));
    await settle(t);
    expect(find.byKey(const Key('offline-refused')), findsOneWidget);
    expect(find.textContaining('এলাকা অনেক বড়'), findsOneWidget);
    expect(find.byKey(const Key('offline-start')), findsNothing);
    expect(warmer.asked, isNull);
    await close(t, h);
  });
}
