@Tags(['screenshots'])
library;

import 'package:ashar_alo/core/map/map_tiles.dart';
import 'package:ashar_alo/core/providers.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'shot_helpers.dart';

/// The day's route (FR-MF-327) and the offline area download (FR-MF-328).
/// Regenerate: `flutter test --tags screenshots --update-goldens`.
void main() {
  setUpAll(loadShotFonts);

  const tall = Size(412, 2000);
  testWidgets('route bn light (on duty)', (t) async => takeShot(t, await readyShot(t, size: tall), 'route/route-bn-light', go: '/route'));
  testWidgets('route en dark (on duty)', (t) async => takeShot(t, await readyShot(t, size: tall, lang: 'en', dark: true), 'route/route-en-dark', go: '/route'));
  testWidgets('route off duty bn light', (t) async => takeShot(t, await readyShot(t, workIn: false, collect: false), 'route/route-off-duty-bn-light', go: '/route'));
  testWidgets('route 360 scale 1.3', (t) async => takeShot(t, await readyShot(t, size: const Size(360, 780), textScale: 1.3), 'route/route-bn-360-scale130', go: '/route'));

  MapProviderConfig allowing({double? maxAreaKm2}) => MapProviderConfig(
    kind: MapProviderKind.osm,
    urlTemplate: osmUrlTemplate,
    attribution: osmAttribution,
    offline: MapOfflinePolicy(allowed: true, maxAreaKm2: maxAreaKm2, maxZoom: 16, downloadUrl: osmUrlTemplate, maxRequestsPerSecond: 2),
  );
  testWidgets('offline map bn light', (t) async {
    final h = await readyShot(t, setup: (h) async => h.read(mapProviderConfigProvider.notifier).state = allowing(maxAreaKm2: 500));
    await takeShot(t, h, 'route/offline-map-bn-light', go: '/map/offline');
  });
  testWidgets('offline map en dark', (t) async {
    final h = await readyShot(t, lang: 'en', dark: true, setup: (h) async => h.read(mapProviderConfigProvider.notifier).state = allowing(maxAreaKm2: 500));
    await takeShot(t, h, 'route/offline-map-en-dark', go: '/map/offline');
  });
  testWidgets('offline map too large bn light', (t) async {
    final h = await readyShot(t, setup: (h) async => h.read(mapProviderConfigProvider.notifier).state = allowing(maxAreaKm2: 0.5));
    await takeShot(t, h, 'route/offline-map-too-large-bn-light', go: '/map/offline');
  });
}
